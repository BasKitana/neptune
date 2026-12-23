const assert = require('node:assert/strict');
const {run} = require('../../skills/neptune/scripts/hook-entry.cjs');
const env={NEPTUNE_ACTIVE:'1',HERDR_ENV:'1',HERDR_PANE_ID:'fixture-pane'};
for(const platform of ['win32','linux']) {
 const origin=platform==='win32'?'windows':'ubuntu';
 for(const agent of ['codex','claude']) {
  let calls=[];
  run('name',origin,agent,{env,platform,spawn:(cmd,args)=>{calls.push({cmd,args});return {status:0};}});
  assert.equal(calls.length,1);
  assert.equal(calls[0].args[calls[0].args.indexOf('--display-agent')+1],agent);
  calls=[];
  run(agent+'-session',origin,undefined,{env,platform,home:platform==='win32'?'C:\\Users\\fixture':'/home/fixture',input:'{}',spawn:(cmd,args)=>{calls.push({cmd,args});return {status:0};}});
  assert.equal(calls.length,1);
  assert.equal(calls[0].cmd,platform==='win32'?'powershell.exe':'bash');
  assert(calls[0].args.some(s=>s.includes('herdr-agent-state.')));
 }
}
// Grok discovers the Claude SessionStart and Stop commands via compatibility.
for (const imported of [true,false]) {
 const calls=[];
 const options={platform:'win32',env:imported?{...env,GROK_HOOK_EVENT:'session_start',GROK_SESSION_ID:'test'}:env,
   spawn:(cmd,args)=>{calls.push(args);return {status:0};},input:'{}'};
 if (imported) run('claude-session','windows',undefined,options);
 run('name','windows',imported?'claude':'grok',options);
 assert.deepEqual(calls,[['pane','report-metadata',env.HERDR_PANE_ID,'--source','neptune-role','--display-agent','grok','--token','role=grok']]);
}
let calls=0;
run('worker-stop','windows',undefined,{env:{...env,GROK_HOOK_EVENT:'stop',NEPTUNE_SUPERVISOR_PANE:'fixture-parent'},platform:'win32',input:'{}',spawn:()=>{calls++;}});
for(const kind of ['delegation-tool','delegation-prompt']) run(kind,'windows',undefined,{env,platform:'win32',spawn:()=>{calls++;}});
run('name','windows','codex',{env:{},platform:'win32',spawn:()=>{calls++;}});
run('name','ubuntu','codex',{env,platform:'win32',spawn:()=>{calls++;}});
run('name','windows',undefined,{env,platform:'win32',spawn:()=>{calls++;}});
run('worker-stop','windows',undefined,{env,platform:'win32',spawn:()=>{calls++;}});
assert.equal(calls,0);
for(const result of [{status:1,stderr:'fixture failure'},{error:new Error('fixture timeout')}]) {
 let warning='';
 assert.equal(run('name','windows','codex',{env,platform:'win32',spawn:()=>result,warn:s=>warning=s}),0);
 assert(warning.includes('fixture'));
}
let report;
run('worker-stop','ubuntu',undefined,{env:{...env,NEPTUNE_SUPERVISOR_PANE:'fixture-parent'},platform:'linux',home:'/home/fixture',input:'{"last_assistant_message":"done"}',spawn:(cmd,args,options)=>{report={cmd,args,options};return {status:0};}});
assert.equal(report.cmd,'python3');
assert.deepEqual(report.args,['/home/fixture/.local/share/neptune/herdr_agents.py','report-hook']);
assert.equal(report.options.input,'{"last_assistant_message":"done"}');
console.log('PASS: CLI labels including Grok compatibility, native session hooks, inactive/foreign no-ops, retired gates, nonblocking failures, worker reports.');
