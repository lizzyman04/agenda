// Sample data. Field names follow the app's own forms.
const T=[
{t:'Fechar proposta do cliente',s:'g',u:1,i:1,h:'10:00',c:'computador',n:'Enviar a versão final com o novo prazo.',sub:[['Rever valores',1],['Atualizar prazo',1],['Enviar por e-mail',0]],p:'Alta'},
{t:'Ligar para o contador',s:'m',u:1,i:1,h:'11:30',c:'telefone',p:'Alta'},{t:'Rever orçamento de janeiro',s:'m',u:0,i:1,h:'14:00',c:'computador',p:'Média'},{t:'Preparar lista do mercado',s:'m',u:1,i:0,h:'17:00',c:'casa',p:'Média'},
{t:'Pagar internet',s:'p',u:1,i:1,c:'telefone',d:1,p:'Alta'},{t:'Responder à Carla',s:'p',u:1,i:0,c:'telefone',d:1,p:'Média',w:'Carla'},{t:'Marcar dentista',s:'p',u:0,i:1,c:'telefone',p:'Média'},{t:'Regar as plantas',s:'p',u:1,i:0,c:'casa',p:'Baixa',r:'Diário'},{t:'Arrumar a mesa',s:'p',u:0,i:0,c:'casa',p:'Baixa'}];
const LIM={g:1,m:3,p:5},SZ={g:'Grande',m:'Média',p:'Pequena'},QD=['Fazer agora','Agendar','Delegar','Eliminar'];
const quad=x=>x.i?(x.u?0:1):(x.u?2:3);
const OPEN=10000; // balance before December
const X=[
{d:24,t:'Jantar de Natal',c:'Lazer',a:-2600},{d:24,t:'Mercado central',c:'Alimentação',a:-2000},{d:22,t:'Combustível',c:'Transporte',a:-3150},{d:20,t:'Cinema',c:'Lazer',a:-1400},{d:18,t:'Padaria',c:'Alimentação',a:-800},{d:12,t:'Chapa',c:'Transporte',a:-1000},{d:7,t:'Supermercado',c:'Alimentação',a:-5600},{d:1,t:'Aluguel',c:'Moradia',a:-7200},{d:1,t:'Salário',c:'Salário',a:62000}];
const L={'Alimentação':12000,'Moradia':12000,'Transporte':5000,'Lazer':3500};
const CATS=['Alimentação','Transporte','Moradia','Saúde','Educação','Lazer','Roupas','Tecnologia','Outros'],INC=['Salário','Freelance','Investimentos','Outros'];
const G=[{t:'Notebook novo',v:36000,o:60000,e:'30/06/2027',h:[['15 dez',6000],['14 nov',10000],['10 out',20000]]},{t:'Reserva de emergência',v:15000,o:100000,e:'Sem prazo',h:[['2 dez',5000],['1 nov',10000]]}];
const D=[{t:'Empréstimo do carro',k:'pay',w:'Banco',a:18000,e:'10/01/2027'},{t:'Almoço da equipe',k:'pay',w:'Marta',a:850,e:'28/12/2026'},{t:'Venda da bicicleta',k:'rec',w:'Paulo',a:4500,e:'05/01/2027'}];
const R=[{t:'Internet',c:'Tecnologia',a:2500,y:'Mensal',e:'Vence hoje',now:1,on:1},{t:'Aluguel',c:'Moradia',a:7200,y:'Mensal',e:'1 de janeiro',on:1},{t:'Seguro',c:'Transporte',a:9600,y:'Anual',e:'14 de março',on:1},{t:'Academia',c:'Saúde',a:1800,y:'Mensal',e:'Pausado',on:0}];
const SET={pin:true,bio:false,lock:'1 minuto',lang:'Português (Brasil)',theme:'Claro',types:{'Lembretes de tarefas':1,'Resumo da manhã':1,'Alertas de orçamento':1,'Lembretes de dívidas':1,'Contas e assinaturas':1,'Alertas de metas':0,'Frases motivacionais':0},quiet:1};
const GTD=[
{q:'O que precisa ser feito?',k:'title'},
{q:'Esta tarefa precisa realmente ser feita?',yn:1},
{q:'Outra pessoa pode fazer essa tarefa por você?',yn:1},
{q:'Esta tarefa pode ser feita em menos de 10 minutos?',yn:1},
{q:'Esta tarefa é importante para seus objetivos e projetos?',yn:1},
{q:'Qual a data limite para esta tarefa ser concluída?',o:['Hoje','Amanhã','Esta semana','Este mês','Sem prazo','Data personalizada']},
{q:'Qual o impacto se esta tarefa não for concluída?',o:['Muito negativo: tudo depende disso','Negativo: objetivos importantes afetados','Moderado: alguns objetivos afetados','Leve: poucos objetivos afetados','Muito leve: atrasos mínimos']},
{q:'Qual é o contexto desta tarefa?',o:['@casa','@computador','@telefone','Pular']}];
