"""tracker #96 review probe (starscream): adversarial bodies for request_check's masked diff (A4.3). No call, no write.
Bodies are mock_reader.make_body's (the real Sonnet template, the mock e-mail), then edited so that a differing key
carries the e-mail in several forms, or the cwd itself carries it. Prints, per case, the reasons and whether any form
of the e-mail (the address, its local part, its domain) survives in the kept diffs."""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE); sys.dont_write_bytecode = True
import mock_reader as MR, request_check as RQ
SP, UT = 'SYSTEM PROMPT', 'USER TEXT'
local, dom = MR.EMAIL.split('@')
def run(name, edit, cwd='/private/tmp/obelisk95-reader.AbCdEf'):
    b = MR.make_body(SP, UT, cwd)
    edit(b)
    diffs = {}
    good, why = RQ.check_body(b, cwd, SP, UT, model=MR.MODEL, diffs=diffs)
    text = ' '.join(diffs.values())
    leak = [f for f in (MR.EMAIL, local, dom, local.replace('.', '%2E')) if f in text]
    print(f'{name}: ok={good}; reasons={[r[:40] for r in why]}; kept={ {k: (v[:70] + "...") for k, v in diffs.items()} }; '
          f'LEAK={leak or "none"}')
def env_add(s):
    def f(b):
        b['messages'][1]['content'][0]['text'] += s
    return f
run('plain e-mail in env', env_add(f'\nThe account is {MR.EMAIL}.'))
run('url-encoded @', env_add(f'\nacct {local}%40{dom}'))
run('fullwidth @', env_add(f'\nacct {local}＠{dom}'))
run('spaced (at)', env_add(f'\nacct {local} (at) {dom.replace(".", " dot ")}'))
run('local part only', env_add(f'\nuser {local}'))
run('e-mail in thinking value', lambda b: b.__setitem__('thinking', {'type': 'adaptive', 'note': MR.EMAIL}))
run('e-mail in the cwd itself', env_add('\nextra line'), cwd=f'/private/tmp/obelisk95-reader.{MR.EMAIL}')
run('token line removed (the S0 case)', lambda b: b['messages'][1]['content'][0].__setitem__(
    'text', b['messages'][1]['content'][0]['text'].replace('\n\n<total_tokens>15000000 tokens left</total_tokens>', '')))
