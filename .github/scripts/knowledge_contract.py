"""Fixed reference overlay contract; no product runtime source or network execution."""
import json
import re
import hashlib

NAME = 'tool-assistant-knowledge-v1.1.json'

ROLE = 'SignedOnlineKnowledgeReferenceOverlay'

CODE = re.compile(r'\b0x[0-9a-fA-F]{8}\b')

SOURCES = (
    {'Id': 'windows-server', 'Scope': 'Windows Server volume activation (KMS/MAK)',
     'Title': 'Troubleshoot Windows activation error codes',
     'Url': 'https://learn.microsoft.com/en-us/troubleshoot/windows-server/licensing-and-activation/troubleshoot-activation-error-codes'},
    {'Id': 'office-volume', 'Scope': 'Office volume activation; not Microsoft 365 subscription activation',
     'Title': 'Troubleshoot volume activation of Office',
     'Url': 'https://learn.microsoft.com/en-us/office/volume-license-activation/troubleshoot-volume-activation-of-office'},
    {'Id': 'windows-client', 'Scope': 'Windows client activation; check the edition and license channel',
     'Title': 'Get help with Windows activation errors',
     'Url': 'https://support.microsoft.com/en-us/windows/activation/get-help-with-windows-activation-errors'},
    {'Id': 'office-client', 'Scope': 'Microsoft 365 / Office activation; check the exact product and license type',
     'Title': 'Unlicensed Product and activation errors in Office',
     'Url': 'https://support.microsoft.com/en-us/microsoft-365-activation-licensing/office-install/unlicensed-product-and-activation-errors-in-office'},
)

def sha(data):
    return hashlib.sha256(data).hexdigest().upper()

def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')

def reference_entry(source, code=None, contract_version='1.1'):
    key = source['Id'] + ('-' + code.lower() if code else '-guide')
    topic = code or source['Title']
    day = source['CheckedAtUtc'][:10]
    vi = (f'Tham khảo Microsoft: {topic}. Phạm vi tài liệu: {source["Scope"]}. '
          f'Nguồn: {source["Url"]}. Ngày đối chiếu nguồn: {day}. '
          'Đây chỉ là mục tham khảo tự động, không phải chẩn đoán đã xác nhận trên máy này. '
          'Cần đối chiếu sản phẩm, phiên bản, kênh bản quyền và báo cáo cục bộ; '
          'không suy ra máy vi phạm bản quyền chỉ từ mã lỗi. Không tự thực hiện sửa chữa.')
    en = (f'Microsoft reference: {topic}. Article scope: {source["Scope"]}. '
          f'Source: {source["Url"]}. Source checked: {day}. '
          'Automatically maintained reference only, not a confirmed diagnosis of this device. '
          'Check the product, version, license channel and local report; an error code alone '
          'does not prove a licensing violation. No repair is performed automatically.')
    words = ([code, source['Id'] + ' ' + code] if code else
             [source['Title'], source['Id'] + ' activation reference'])
    if code and contract_version == '1.1':
        words = [source['Id'] + ' ' + code, source['Id'] + ' activation ' + code]
    return {'Id': 'msref-' + key, 'TitleVi': 'Tham khảo Microsoft: ' + topic,
            'TitleEn': 'Microsoft reference: ' + topic, 'Keywords': words,
            'AnswerVi': vi, 'AnswerEn': en}

def generated_entries(base, sources, contract_version='1.1'):
    known = {m.group().casefold() for m in CODE.finditer(json.dumps(base['Entries']))}
    result = []
    for source in sources:
        result.append(reference_entry(source, contract_version=contract_version))
        for code in source['Codes']:
            # Never compete with an existing curated answer for a known code.
            if code.casefold() not in known:
                result.append(reference_entry(source, code, contract_version))
    return result

def validate_sources(sources):
    if not isinstance(sources, list) or len(sources) != len(SOURCES):
        raise ValueError('All approved sources are required')
    for spec, source in zip(SOURCES, sources):
        if any(source.get(k) != v for k, v in spec.items()):
            raise ValueError('Source identity/scope differs from allowlist')
        if not re.fullmatch('[0-9A-F]{64}', source.get('ContentSha256', '')):
            raise ValueError('Invalid source hash')
        if not re.fullmatch(r'\d{4}-\d\d-\d\dT.*Z', source.get('CheckedAtUtc', '')):
            raise ValueError('Invalid source check date')
        if not isinstance(source['Codes'], list) or len(source['Codes']) > 100:
            raise ValueError('Invalid code collection')
        if source['Codes'] != sorted(set(source['Codes'])):
            raise ValueError('Duplicate/unsorted codes')
        if any(not re.fullmatch('0x[0-9A-F]{8}', x) for x in source['Codes']):
            raise ValueError('Invalid error identifier')

def validate_candidate(base, candidate, sources, contract_version='1.1'):
    if contract_version not in ('1.0', '1.1'):
        raise ValueError('Unsupported reference contract')
    validate_sources(sources)
    fixed = set(base) - {'Entries', 'UpdatedAtUtc', 'KnowledgeVersion'}
    if set(candidate) != set(base) or any(candidate[k] != base[k] for k in fixed):
        raise ValueError('Schema/scope/compatibility change is not reference maintenance')
    expected = base['Entries'] + generated_entries(base, sources, contract_version)
    if candidate['Entries'] != expected:
        raise ValueError('Curated entries changed or non-template advice was introduced')
    if not 20 <= len(expected) <= 500 or len(encode(candidate)) > 2 * 1024 * 1024:
        raise ValueError('Candidate exceeds unchanged production limits')
    ids = [e['Id'] for e in expected]
    if len(ids) != len(set(ids)):
        raise ValueError('Duplicate entry identifier')
    version = tuple(map(int, candidate['KnowledgeVersion'].split('.')))
    if len(version) != 3 or version <= tuple(map(int, base['KnowledgeVersion'].split('.'))):
        raise ValueError('Knowledge version must increase')
    return True
