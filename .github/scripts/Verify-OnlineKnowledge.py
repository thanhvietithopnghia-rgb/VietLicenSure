"""Reference-overlay contract only; not VietLicenSure runtime source."""
import json
import sys
from pathlib import Path
from knowledge_contract import NAME, ROLE, validate_candidate, sha

def require(condition):
    if not condition:
        raise ValueError('Online knowledge context contract violation')

root = Path(sys.argv[1])
context = json.loads((root / 'ONLINE-KNOWLEDGE-CONTEXT.json').read_text(encoding='utf-8-sig'))
require(context['SchemaVersion'] == '1.0' and context['Role'] == ROLE)
require(context['ReviewStatus'] == 'AutomatedReferenceOnly')
require(context['RuntimeExecutableChanged'] is False)
require(context['QuestionUpload'] is False and context['ReportUpload'] is False)
require(context['AutomaticRemediation'] is False)
require(context['BaseKnowledgeVersion'] == '1.33.0')
require(context['BasePath'] == 'online-knowledge/baseline.json')
require(context['BaseSignaturePath'] == 'online-knowledge/baseline.json.p7s')
base = json.loads((root / context['BasePath']).read_text(encoding='utf-8-sig'))
candidate = json.loads((root / NAME).read_text(encoding='utf-8-sig'))
require(candidate['KnowledgeVersion'] == context['Knowledge']['Version'])
require(sha((root / NAME).read_bytes()) == context['Knowledge']['Sha256'])
require(sha((root / (NAME+'.p7s')).read_bytes()) == context['Knowledge']['SignatureSha256'])
require(len((root / NAME).read_bytes()) == context['Knowledge']['Size'])
validate_candidate(base, candidate, context['Sources'])
print('ONLINE KNOWLEDGE CONTRACT: PASS; baseline preserved; fixed templates; 4 allowed Microsoft sources')
