// Sample data. Field names follow the app's own forms.
const T=[
{t:'Fechar proposta do cliente',s:'g',u:1,i:1,h:'10:00',c:'computador',n:'Enviar a versão final com o novo prazo.',sub:[['Rever valores',1],['Atualizar prazo',1],['Enviar por e-mail',0]],p:'Alta'},
{t:'Ligar para o contador',s:'m',u:1,i:1,h:'11:30',c:'telefone',p:'Alta'},{t:'Rever orçamento de janeiro',s:'m',u:0,i:1,h:'14:00',c:'computador',p:'Média'},{t:'Preparar lista do mercado',s:'m',u:1,i:0,h:'17:00',c:'casa',p:'Média'},
{t:'Comprar pão',s:'p',u:1,i:1,c:'telefone',d:1,p:'Alta'},{t:'Responder à Carla',s:'p',u:1,i:0,c:'telefone',d:1,p:'Média',w:'Carla'},{t:'Marcar dentista',s:'p',u:0,i:1,c:'telefone',p:'Média'},{t:'Regar as plantas',s:'p',u:1,i:0,c:'casa',p:'Baixa',r:'Diário'},{t:'Arrumar a mesa',s:'p',u:0,i:0,c:'casa',p:'Baixa'}];
const LIM={g:1,m:3,p:5},SZ={g:'Grande',m:'Média',p:'Pequena'},QD=['Fazer agora','Agendar','Delegar','Eliminar'];
const quad=x=>x.i?(x.u?0:1):(x.u?2:3);
// Wallets with what they held before December, and money moved between them.
const W=[{n:'Banco',o:2500},{n:'M-Pesa',o:6000},{n:'e-Mola',o:1500}],MV=[{f:0,t:1,a:8000},{f:0,t:2,a:3000}],OPEN=10000;
const X=[
{d:24,t:'Jantar de Natal',w:1,c:'Lazer',a:-2600},{d:24,t:'Mercado central',w:1,c:'Alimentação',a:-2000},{d:22,t:'Combustível',c:'Transporte',a:-3150},{d:20,t:'Cinema',w:1,c:'Lazer',a:-1400},{d:18,t:'Padaria',w:1,c:'Alimentação',a:-800},{d:12,t:'Chapa',w:2,c:'Transporte',a:-1000},{d:7,t:'Supermercado',c:'Alimentação',a:-5600},{d:1,t:'Aluguel',c:'Moradia',a:-7200},{d:1,t:'Salário',c:'Salário',a:62000}];
const L={'Alimentação':12000,'Moradia':12000,'Transporte':5000,'Lazer':3500};
const CATS=['Alimentação','Transporte','Moradia','Saúde','Educação','Lazer','Roupas','Tecnologia','Outros'],INC=['Salário','Freelance','Investimentos','Outros'];
// dd: days from today, 25 December. mo: months to the deadline.
const G=[{t:'Viagem de férias',v:6500,o:10000,e:'10 de jan. de 2027',dd:16,mo:1,h:[['15 de dez. de 2026',2500],['14 de nov. de 2026',4000]]},{t:'Notebook novo',v:36000,o:60000,e:'30 de jun. de 2027',dd:187,mo:6,h:[['15 de dez. de 2026',6000],['14 de nov. de 2026',10000],['10 de out. de 2026',20000]]},{t:'Reserva de emergência',v:15000,o:100000,e:'Sem prazo',h:[['2 de dez. de 2026',5000],['1 de nov. de 2026',10000]]}];
const D=[{t:'Empréstimo do carro',k:'pay',w:'Banco',a:18000,p:6000,e:'10/01/2027',h:[['10 de dez. de 2026',6000]]},{t:'Almoço da equipe',k:'pay',w:'Marta',a:850,e:'28/12/2026'},{t:'Venda da bicicleta',k:'rec',w:'Paulo',a:4500,e:'05/01/2027'}];
// k: 'in' for income. m: still due this month. now: due today. e: next date, n: the one after.
const R=[{t:'Salário',k:'in',c:'Salário',a:62000,y:'Mensal',e:'1 de jan. de 2027',n:'1 de fev. de 2027',dd:7,on:1,h:[['1 de dez. de 2026',62000],['3 de nov. de 2026',60000,'2 dias depois do prazo'],['1 de out. de 2026',60000]]},{t:'Aulas particulares',k:'in',c:'Freelance',a:3000,y:'Mensal',e:'29 de dez. de 2026',n:'29 de jan. de 2027',dd:4,m:1,on:1,h:[['29 de nov. de 2026',3000],['29 de out. de 2026',2500]]},{t:'Internet',c:'Tecnologia',a:2500,y:'Mensal',e:'25 de dez. de 2026',n:'25 de jan. de 2027',dd:0,m:1,now:1,on:1,h:[['25 de nov. de 2026',2500]]},{t:'Aluguel',c:'Moradia',a:7200,y:'Mensal',e:'1 de jan. de 2027',n:'1 de fev. de 2027',dd:7,on:1,h:[['1 de dez. de 2026',7200]]},{t:'Seguro',c:'Transporte',a:9600,y:'Anual',e:'14 de mar. de 2027',dd:79,on:1},{t:'Academia',c:'Saúde',a:1800,y:'Mensal',e:'5 de jan. de 2027',dd:11,on:0}];
// Calendar: the days of December around today
const EV=[{on:3,t:'Consulta médica',h:'09:00',d:1},{on:8,t:'Entregar relatório',h:'15:00',d:1},{on:8,t:'Comprar presentes',d:1},{on:14,t:'Reunião de equipe',h:'10:00',d:1},{on:18,t:'Almoço com Marta',h:'13:00',d:1},{on:21,t:'Reunião de equipe',h:'10:00',d:1},{on:22,t:'Academia',h:'18:30',d:1},{on:23,t:'Embrulhar presentes',h:'19:00',d:1},{on:24,t:'Preparar a ceia',h:'16:00',d:1},{on:26,t:'Visitar a família',h:'11:00'},{on:27,t:'Planejar a semana',h:'18:00'},{on:28,t:'Reunião de equipe',h:'10:00'},{on:30,t:'Fazer as malas'},{on:30,t:'Revisar objetivos',h:'17:00'}];
const SET={cur:'MT',pos:'Direita',quote:1,intro:1,pin:true,bio:false,lock:'1 minuto',lang:'Português',theme:'Claro',types:{'Lembretes de tarefas':1,'Lembretes de tarefas recorrentes':1,'Resumo da manhã':1,'Alertas de orçamento':1,'Lembretes de dívidas':1,'Alertas de objetivos':1,'Contas e assinaturas':1,'Frases motivacionais':1},quiet:1};
const GTD=[
{q:'O que precisa ser feito?',k:'title'},
{q:'Esta tarefa precisa realmente ser feita?',yn:1},
{q:'Outra pessoa pode fazer essa tarefa por você?',yn:1},
{q:'Esta tarefa pode ser feita em menos de 10 minutos?',yn:1},
{q:'Esta tarefa é importante para seus objetivos e projetos?',yn:1},
{q:'Qual a data limite para esta tarefa ser concluída?',o:['Hoje','Amanhã','Esta semana','Este mês','Sem prazo','Data personalizada']},
{q:'Qual o impacto se esta tarefa não for concluída?',o:['Muito negativo: tudo depende disso','Negativo: objetivos importantes afetados','Moderado: alguns objetivos afetados','Leve: poucos objetivos afetados','Muito leve: atrasos mínimos']},
{q:'Qual é o contexto desta tarefa?',o:['@casa','@computador','@telefone','Pular']}];
