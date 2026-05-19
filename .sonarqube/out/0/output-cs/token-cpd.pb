 
<C:\Cursocs\BlogPessoal\BlogPessoal\Services\IA\IIAService.cs
	namespace 	
BlogPessoal
 
. 
Services 
{ 
public 

	interface 

IIAService 
{ 
Task 
< 
ResultadoIA 
> 
GerarResumoAsync *
(* +
string+ 1
conteudo2 :
): ;
;; <
}		 
}

 π
;C:\Cursocs\BlogPessoal\BlogPessoal\Services\IAuthService.cs
	namespace 	
BlogPessoal
 
. 
Services 
{ 
public 

	interface 
IAuthService !
{		 
Task 
< 
Usuario 
? 
> !
CadastrarUsuarioAsync ,
(, -
Usuario- 4
usuario5 <
)< =
;= >
Task 
< 
UsuarioLogin 
? 
> "
AutenticarUsuarioAsync 2
(2 3
UsuarioLogin3 ?
usuarioLogin@ L
)L M
;M N
} 
} ¿@
<C:\Cursocs\BlogPessoal\BlogPessoal\Services\GeminiService.cs
	namespace 	
BlogPessoal
 
. 
Services 
. 
IA !
{		 
public

 

class

 
GeminiService

 
:

  

IIAService

! +
{ 
private 
readonly 

HttpClient #
_httpClient$ /
;/ 0
private 
readonly 
string 
_apiKey  '
;' (
private 
const 
string 
CategoriaPadrao ,
=- .
$str/ 6
;6 7
private 
static 
readonly !
JsonSerializerOptions  5
_jsonOptions6 B
=C D
newE H!
JsonSerializerOptionsI ^
{ 	'
PropertyNameCaseInsensitive '
=( )
true* .
} 	
;	 

public 
GeminiService 
( 

HttpClient '

httpClient( 2
,2 3
IConfiguration4 B
configurationC P
)P Q
{ 	
_httpClient 
= 

httpClient $
;$ %
_apiKey 
= 
configuration #
[# $
$str$ 3
]3 4
??5 7
string8 >
.> ?
Empty? D
;D E
} 	
public 
async 
Task 
< 
ResultadoIA %
>% &
GerarResumoAsync' 7
(7 8
string8 >
conteudo? G
)G H
{   	
if!! 
(!! 
string!! 
.!! 
IsNullOrWhiteSpace!! )
(!!) *
_apiKey!!* 1
)!!1 2
)!!2 3
{"" 
return## 
new## 
ResultadoIA## &
{$$ 
Resumo%% 
=%% 
$str%% F
,%%F G
Tags&& 
=&& 
$str&& /
,&&/ 0
	Categoria'' 
='' 
CategoriaPadrao''  /
}(( 
;(( 
})) 
var,, 
url,, 
=,, 
$",, 
$str,, u
{,,u v
_apiKey,,v }
},,} ~
",,~ 
;	,, Ä
var// 
prompt// 
=// 
$str// b
+//c d
$str00 j
+00k l
$str	11 Ú
+
11Û Ù
$str22 >
+22? @
$"33 
$str33 /
{33/ 0
conteudo330 8
}338 9
"339 :
;33: ;
var55 
requestBody55 
=55 
new55 !
{66 
contents77 
=77 
new77 
[77 
]77  
{88 
new99 
{99 
parts99 
=99  !
new99" %
[99% &
]99& '
{99( )
new99* -
{99. /
text990 4
=995 6
prompt997 =
}99> ?
}99@ A
}99B C
}:: 
};; 
;;; 
var== 
jsonRequest== 
=== 
JsonSerializer== ,
.==, -
	Serialize==- 6
(==6 7
requestBody==7 B
)==B C
;==C D
var>> 
content>> 
=>> 
new>> 
StringContent>> +
(>>+ ,
jsonRequest>>, 7
,>>7 8
Encoding>>9 A
.>>A B
UTF8>>B F
,>>F G
$str>>H Z
)>>Z [
;>>[ \
try@@ 
{AA 
varBB 
responseBB 
=BB 
awaitBB $
_httpClientBB% 0
.BB0 1
	PostAsyncBB1 :
(BB: ;
urlBB; >
,BB> ?
contentBB@ G
)BBG H
;BBH I
ifDD 
(DD 
!DD 
responseDD 
.DD 
IsSuccessStatusCodeDD 1
)DD1 2
{EE 
returnFF 
newFF 
ResultadoIAFF *
{GG 
ResumoHH 
=HH  
$strHH! Y
,HHY Z
TagsII 
=II 
$strII *
,II* +
	CategoriaJJ !
=JJ" #
CategoriaPadraoJJ$ 3
}KK 
;KK 
}LL 
varNN 
jsonResponseNN  
=NN! "
awaitNN# (
responseNN) 1
.NN1 2
ContentNN2 9
.NN9 :
ReadAsStringAsyncNN: K
(NNK L
)NNL M
;NNM N
usingPP 
varPP 
docPP 
=PP 
JsonDocumentPP  ,
.PP, -
ParsePP- 2
(PP2 3
jsonResponsePP3 ?
)PP? @
;PP@ A
varQQ 
textResponseQQ  
=QQ! "
docQQ# &
.QQ& '
RootElementQQ' 2
.RR 
GetPropertyRR  
(RR  !
$strRR! -
)RR- .
[RR. /
$numRR/ 0
]RR0 1
.SS 
GetPropertySS  
(SS  !
$strSS! *
)SS* +
.TT 
GetPropertyTT  
(TT  !
$strTT! (
)TT( )
[TT) *
$numTT* +
]TT+ ,
.UU 
GetPropertyUU  
(UU  !
$strUU! '
)UU' (
.VV 
	GetStringVV 
(VV 
)VV  
?VV  !
.VV! "
TrimVV" &
(VV& '
)VV' (
??VV) +
stringVV, 2
.VV2 3
EmptyVV3 8
;VV8 9
ifYY 
(YY 
textResponseYY  
.YY  !

StartsWithYY! +
(YY+ ,
$strYY, 1
)YY1 2
)YY2 3
{ZZ 
textResponse[[  
=[[! "
textResponse[[# /
.[[/ 0
Replace[[0 7
([[7 8
$str[[8 A
,[[A B
$str[[C E
)[[E F
.[[F G
Replace[[G N
([[N O
$str[[O T
,[[T U
$str[[V X
)[[X Y
.[[Y Z
Trim[[Z ^
([[^ _
)[[_ `
;[[` a
}\\ 
var__ 
dadosIa__ 
=__ 
JsonSerializer__ ,
.__, -
Deserialize__- 8
<__8 9
ResultadoIAResposta__9 L
>__L M
(__M N
textResponse__N Z
,__Z [
_jsonOptions__\ h
)__h i
;__i j
returnaa 
newaa 
ResultadoIAaa &
{bb 
Resumocc 
=cc 
dadosIacc $
?cc$ %
.cc% &
Resumocc& ,
??cc- /
$strcc0 R
,ccR S
Tagsdd 
=dd 
dadosIadd "
?dd" #
.dd# $
Tagsdd$ (
??dd) +
CategoriaPadraodd, ;
,dd; <
	Categoriaee 
=ee 
dadosIaee  '
?ee' (
.ee( )
	Categoriaee) 2
??ee3 5
$stree6 B
}ff 
;ff 
}gg 
catchhh 
{ii 
returnjj 
newjj 
ResultadoIAjj &
{kk 
Resumoll 
=ll 
$strll [
,ll[ \
Tagsmm 
=mm 
$strmm *
,mm* +
	Categoriann 
=nn 
CategoriaPadraonn  /
}oo 
;oo 
}pp 
}qq 	
privatett 
sealedtt 
classtt 
ResultadoIARespostatt 0
{uu 	
publicvv 
stringvv 
Resumovv  
{vv! "
getvv# &
;vv& '
setvv( +
;vv+ ,
}vv- .
=vv/ 0
stringvv1 7
.vv7 8
Emptyvv8 =
;vv= >
publicww 
stringww 
Tagsww 
{ww  
getww! $
;ww$ %
setww& )
;ww) *
}ww+ ,
=ww- .
stringww/ 5
.ww5 6
Emptyww6 ;
;ww; <
publicxx 
stringxx 
	Categoriaxx #
{xx$ %
getxx& )
;xx) *
setxx+ .
;xx. /
}xx0 1
=xx2 3
stringxx4 :
.xx: ;
Emptyxx; @
;xx@ A
}yy 	
}zz 
}{{ ‡:
:C:\Cursocs\BlogPessoal\BlogPessoal\Services\AuthService.cs
	namespace 	
BlogPessoal
 
. 
Services 
{ 
public 

class 
AuthService 
: 
IAuthService +
{ 
private 
readonly 
IUsuarioRepository +
_usuarioRepository, >
;> ?
private 
readonly 
IConfiguration '
_configuration( 6
;6 7
private 
readonly 
PasswordHasher '
<' (
Usuario( /
>/ 0
_passwordHasher1 @
;@ A
public 
AuthService 
( 
IUsuarioRepository -
usuarioRepository. ?
,? @
IConfigurationA O
configurationP ]
)] ^
{ 	
_usuarioRepository 
=  
usuarioRepository! 2
;2 3
_configuration 
= 
configuration *
;* +
_passwordHasher 
= 
new !
PasswordHasher" 0
<0 1
Usuario1 8
>8 9
(9 :
): ;
;; <
} 	
public 
async 
Task 
< 
Usuario !
?! "
>" #!
CadastrarUsuarioAsync$ 9
(9 :
Usuario: A
usuarioB I
)I J
{ 	
var 
buscaUsuario 
= 
await $
_usuarioRepository% 7
.7 8!
BuscarPorUsuarioAsync8 M
(M N
usuarioN U
.U V
UsuarioEmailV b
)b c
;c d
if   
(   
buscaUsuario   
!=   
null    $
)  $ %
return  & ,
null  - 1
;  1 2
usuario## 
.## 
Senha## 
=## 
_passwordHasher## +
.##+ ,
HashPassword##, 8
(##8 9
usuario##9 @
,##@ A
usuario##B I
.##I J
Senha##J O
)##O P
;##P Q
return%% 
await%% 
_usuarioRepository%% +
.%%+ ,

CriarAsync%%, 6
(%%6 7
usuario%%7 >
)%%> ?
;%%? @
}&& 	
public(( 
async(( 
Task(( 
<(( 
UsuarioLogin(( &
?((& '
>((' ("
AutenticarUsuarioAsync(() ?
(((? @
UsuarioLogin((@ L
usuarioLogin((M Y
)((Y Z
{)) 	
var++ 
buscaUsuario++ 
=++ 
await++ $
_usuarioRepository++% 7
.++7 8!
BuscarPorUsuarioAsync++8 M
(++M N
usuarioLogin++N Z
.++Z [
UsuarioEmail++[ g
)++g h
;++h i
if,, 
(,, 
buscaUsuario,, 
==,, 
null,,  $
),,$ %
return,,& ,
null,,- 1
;,,1 2
var// 
resultadoSenha// 
=//  
_passwordHasher//! 0
.//0 1 
VerifyHashedPassword//1 E
(//E F
buscaUsuario//F R
,//R S
buscaUsuario//T `
.//` a
Senha//a f
,//f g
usuarioLogin//h t
.//t u
Senha//u z
)//z {
;//{ |
if00 
(00 
resultadoSenha00 
==00 !&
PasswordVerificationResult00" <
.00< =
Failed00= C
)00C D
return00E K
null00L P
;00P Q
usuarioLogin33 
.33 
Id33 
=33 
buscaUsuario33 *
.33* +
Id33+ -
;33- .
usuarioLogin44 
.44 
Nome44 
=44 
buscaUsuario44  ,
.44, -
Nome44- 1
;441 2
usuarioLogin55 
.55 
Foto55 
=55 
buscaUsuario55  ,
.55, -
Foto55- 1
;551 2
usuarioLogin66 
.66 
Token66 
=66  
$str66! *
+66+ ,

GerarToken66- 7
(667 8
buscaUsuario668 D
)66D E
;66E F
usuarioLogin77 
.77 
Senha77 
=77  
string77! '
.77' (
Empty77( -
;77- .
return99 
usuarioLogin99 
;99  
}:: 	
private== 
string== 

GerarToken== !
(==! "
Usuario==" )
usuario==* 1
)==1 2
{>> 	
var?? 
tokenHandler?? 
=?? 
new?? "#
JwtSecurityTokenHandler??# :
(??: ;
)??; <
;??< =
varBB 
	jwtSecretBB 
=BB 
_configurationBB *
[BB* +
$strBB+ 7
]BB7 8
??BB9 ;
$strBB< t
;BBt u
varCC 
keyCC 
=CC 
EncodingCC 
.CC 
ASCIICC $
.CC$ %
GetBytesCC% -
(CC- .
	jwtSecretCC. 7
)CC7 8
;CC8 9
varFF 
userIdStringFF 
=FF 
usuarioFF &
.FF& '
IdFF' )
?FF) *
.FF* +
ToStringFF+ 3
(FF3 4
)FF4 5
??FF6 8
stringFF9 ?
.FF? @
EmptyFF@ E
;FFE F
varHH 
tokenDescriptorHH 
=HH  !
newHH" %#
SecurityTokenDescriptorHH& =
{II 
SubjectJJ 
=JJ 
newJJ 
ClaimsIdentityJJ ,
(JJ, -
newJJ- 0
[JJ0 1
]JJ1 2
{KK 
newMM 
ClaimMM 
(MM 

ClaimTypesMM (
.MM( )
NameMM) -
,MM- .
usuarioMM/ 6
.MM6 7
UsuarioEmailMM7 C
??MMD F
stringMMG M
.MMM N
EmptyMMN S
)MMS T
,MMT U
newNN 
ClaimNN 
(NN 

ClaimTypesNN (
.NN( )
NameIdentifierNN) 7
,NN7 8
userIdStringNN9 E
)NNE F
,NNF G
newOO 
ClaimOO 
(OO 

ClaimTypesOO (
.OO( )
RoleOO) -
,OO- .
usuarioOO/ 6
.OO6 7
TipoOO7 ;
??OO< >
stringOO? E
.OOE F
EmptyOOF K
)OOK L
}PP 
)PP 
,PP 
ExpiresQQ 
=QQ 
DateTimeQQ "
.QQ" #
UtcNowQQ# )
.QQ) *
AddHoursQQ* 2
(QQ2 3
$numQQ3 4
)QQ4 5
,QQ5 6
SigningCredentialsRR "
=RR# $
newRR% (
SigningCredentialsRR) ;
(RR; <
newRR< ? 
SymmetricSecurityKeyRR@ T
(RRT U
keyRRU X
)RRX Y
,RRY Z
SecurityAlgorithmsRR[ m
.RRm n 
HmacSha256Signature	RRn Å
)
RRÅ Ç
}SS 
;SS 
varUU 
tokenUU 
=UU 
tokenHandlerUU $
.UU$ %
CreateTokenUU% 0
(UU0 1
tokenDescriptorUU1 @
)UU@ A
;UUA B
returnVV 
tokenHandlerVV 
.VV  

WriteTokenVV  *
(VV* +
tokenVV+ 0
)VV0 1
;VV1 2
}WW 	
}XX 
}YY â(
DC:\Cursocs\BlogPessoal\BlogPessoal\Repositories\UsuarioRepository.cs
	namespace 	
BlogPessoal
 
. 
Repositories "
{		 
public 

class 
UsuarioRepository "
:# $
IUsuarioRepository% 7
{ 
private 
readonly 
AppDbContext %
_context& .
;. /
public 
UsuarioRepository  
(  !
AppDbContext! -
context. 5
)5 6
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
Usuario& -
>- .
>. /
BuscarTodosAsync0 @
(@ A
)A B
{ 	
return 
await 
_context !
.! "
Usuarios" *
. 
AsNoTracking 
( 
) 
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
Usuario !
?! "
>" #
BuscarPorIdAsync$ 4
(4 5
long5 9
id: <
)< =
{ 	
return 
await 
_context !
.! "
Usuarios" *
.   
FirstOrDefaultAsync   $
(  $ %
u  % &
=>  ' )
u  * +
.  + ,
Id  , .
==  / 1
id  2 4
)  4 5
;  5 6
}!! 	
public$$ 
async$$ 
Task$$ 
<$$ 
Usuario$$ !
?$$! "
>$$" #!
BuscarPorUsuarioAsync$$$ 9
($$9 :
string$$: @
usuarioEmail$$A M
)$$M N
{%% 	
return&& 
await&& 
_context&& !
.&&! "
Usuarios&&" *
.'' 
FirstOrDefaultAsync'' $
(''$ %
u''% &
=>''' )
u''* +
.''+ ,
UsuarioEmail'', 8
==''9 ;
usuarioEmail''< H
)''H I
;''I J
}(( 	
public++ 
async++ 
Task++ 
<++ 
Usuario++ !
>++! "

CriarAsync++# -
(++- .
Usuario++. 5
usuario++6 =
)++= >
{,, 	
await-- 
_context-- 
.-- 
Usuarios-- #
.--# $
AddAsync--$ ,
(--, -
usuario--- 4
)--4 5
;--5 6
await.. 
_context.. 
... 
SaveChangesAsync.. +
(..+ ,
).., -
;..- .
return// 
usuario// 
;// 
}00 	
public33 
async33 
Task33 
<33 
Usuario33 !
?33! "
>33" #
AtualizarAsync33$ 2
(332 3
Usuario333 :
usuario33; B
)33B C
{44 	
if66 
(66 
usuario66 
.66 
Id66 
==66 
null66 "
)66" #
return66$ *
null66+ /
;66/ 0
var99 
usuarioLocalizado99 !
=99" #
await99$ )
BuscarPorIdAsync99* :
(99: ;
usuario99; B
.99B C
Id99C E
.99E F
Value99F K
)99K L
;99L M
if:: 
(:: 
usuarioLocalizado:: !
==::" $
null::% )
)::) *
return::+ 1
null::2 6
;::6 7
_context== 
.== 
Entry== 
(== 
usuarioLocalizado== ,
)==, -
.==- .
CurrentValues==. ;
.==; <
	SetValues==< E
(==E F
usuario==F M
)==M N
;==N O
await>> 
_context>> 
.>> 
SaveChangesAsync>> +
(>>+ ,
)>>, -
;>>- .
return@@ 
usuarioLocalizado@@ $
;@@$ %
}AA 	
publicDD 
asyncDD 
TaskDD 
<DD 
boolDD 
>DD 
DeletarAsyncDD  ,
(DD, -
longDD- 1
idDD2 4
)DD4 5
{EE 	
varFF 
usuarioLocalizadoFF !
=FF" #
awaitFF$ )
BuscarPorIdAsyncFF* :
(FF: ;
idFF; =
)FF= >
;FF> ?
ifGG 
(GG 
usuarioLocalizadoGG !
==GG" $
nullGG% )
)GG) *
returnGG+ 1
falseGG2 7
;GG7 8
_contextII 
.II 
UsuariosII 
.II 
RemoveII $
(II$ %
usuarioLocalizadoII% 6
)II6 7
;II7 8
awaitJJ 
_contextJJ 
.JJ 
SaveChangesAsyncJJ +
(JJ+ ,
)JJ, -
;JJ- .
returnKK 
trueKK 
;KK 
}LL 	
}MM 
}NN ø
AC:\Cursocs\BlogPessoal\BlogPessoal\Repositories\TemaRepository.cs
	namespace 	
BlogPessoal
 
. 
Repositories "
{ 
public 

class 
TemaRepository 
:  !
ITemaRepository" 1
{		 
private

 
readonly

 
AppDbContext

 %
_context

& .
;

. /
public 
TemaRepository 
( 
AppDbContext *
context+ 2
)2 3
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
Tema& *
>* +
>+ ,
BuscarTodosAsync- =
(= >
)> ?
{ 	
return 
await 
_context !
.! "
Temas" '
.' (
Include( /
(/ 0
t0 1
=>2 4
t5 6
.6 7
	Postagens7 @
)@ A
.A B
ToListAsyncB M
(M N
)N O
;O P
} 	
public 
async 
Task 
< 
Tema 
? 
>  
BuscarPorIdAsync! 1
(1 2
long2 6
id7 9
)9 :
{ 	
return 
await 
_context !
.! "
Temas" '
.' (
Include( /
(/ 0
t0 1
=>2 4
t5 6
.6 7
	Postagens7 @
)@ A
.A B
FirstOrDefaultAsyncB U
(U V
tV W
=>X Z
t[ \
.\ ]
Id] _
==` b
idc e
)e f
;f g
} 	
public 
async 
Task 
< 
Tema 
> 

CriarAsync  *
(* +
Tema+ /
tema0 4
)4 5
{ 	
await 
_context 
. 
Temas  
.  !
AddAsync! )
() *
tema* .
). /
;/ 0
await 
_context 
. 
SaveChangesAsync +
(+ ,
), -
;- .
return 
tema 
; 
}   	
public"" 
async"" 
Task"" 
<"" 
Tema"" 
>"" 
AtualizarAsync""  .
("". /
Tema""/ 3
tema""4 8
)""8 9
{## 	
_context$$ 
.$$ 
Entry$$ 
($$ 
tema$$ 
)$$  
.$$  !
State$$! &
=$$' (
EntityState$$) 4
.$$4 5
Modified$$5 =
;$$= >
await%% 
_context%% 
.%% 
SaveChangesAsync%% +
(%%+ ,
)%%, -
;%%- .
return&& 
tema&& 
;&& 
}'' 	
public)) 
async)) 
Task)) 
DeletarAsync)) &
())& '
long))' +
id)), .
))). /
{** 	
var++ 
tema++ 
=++ 
await++ 
BuscarPorIdAsync++ -
(++- .
id++. 0
)++0 1
;++1 2
if,, 
(,, 
tema,, 
!=,, 
null,, 
),, 
{-- 
_context.. 
... 
Temas.. 
... 
Remove.. %
(..% &
tema..& *
)..* +
;..+ ,
await// 
_context// 
.// 
SaveChangesAsync// /
(/// 0
)//0 1
;//1 2
}00 
}11 	
}22 
}33 ‘)
EC:\Cursocs\BlogPessoal\BlogPessoal\Repositories\PostagemRepository.cs
	namespace 	
BlogPessoal
 
. 
Repositories "
{ 
public		 

class		 
PostagemRepository		 #
:		$ %
IPostagemRepository		& 9
{

 
private 
readonly 
AppDbContext %
	_contexto& /
;/ 0
public 
PostagemRepository !
(! "
AppDbContext" .
contexto/ 7
)7 8
{ 	
	_contexto 
= 
contexto  
;  !
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
Postagem& .
>. /
>/ 0
BuscarTodosAsync1 A
(A B
)B C
{ 	
return 
await 
	_contexto "
." #
	Postagens# ,
. 
Include 
( 
p 
=> 
p 
.  
Tema  $
)$ %
. 
Include 
( 
p 
=> 
p 
.  
Usuario  '
)' (
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
Postagem "
?" #
># $
BuscarPorIdAsync% 5
(5 6
long6 :
id; =
)= >
{ 	
return 
await 
	_contexto "
." #
	Postagens# ,
. 
Include 
( 
p 
=> 
p 
.  
Tema  $
)$ %
. 
Include 
( 
p 
=> 
p 
.  
Usuario  '
)' (
.   
FirstOrDefaultAsync   $
(  $ %
p  % &
=>  ' )
p  * +
.  + ,
Id  , .
==  / 1
id  2 4
)  4 5
;  5 6
}!! 	
public## 
async## 
Task## 
<## 
Postagem## "
>##" #

CriarAsync##$ .
(##. /
Postagem##/ 7
postagem##8 @
)##@ A
{$$ 	
await%% 
	_contexto%% 
.%% 
	Postagens%% %
.%%% &
AddAsync%%& .
(%%. /
postagem%%/ 7
)%%7 8
;%%8 9
await&& 
	_contexto&& 
.&& 
SaveChangesAsync&& ,
(&&, -
)&&- .
;&&. /
return'' 
postagem'' 
;'' 
}(( 	
public** 
async** 
Task** 
<** 
Postagem** "
?**" #
>**# $
AtualizarAsync**% 3
(**3 4
Postagem**4 <
postagem**= E
)**E F
{++ 	
var,, 
postagemExistente,, !
=,," #
await,,$ )
	_contexto,,* 3
.,,3 4
	Postagens,,4 =
.,,= >
	FindAsync,,> G
(,,G H
postagem,,H P
.,,P Q
Id,,Q S
),,S T
;,,T U
if.. 
(.. 
postagemExistente.. !
==.." $
null..% )
)..) *
return// 
null// 
;// 
	_contexto22 
.22 
Entry22 
(22 
postagemExistente22 -
)22- .
.22. /
CurrentValues22/ <
.22< =
	SetValues22= F
(22F G
postagem22G O
)22O P
;22P Q
postagemExistente55 
.55 
ResumoIA55 &
=55' (
postagem55) 1
.551 2
ResumoIA552 :
;55: ;
postagemExistente66 
.66 
TagsIA66 $
=66% &
postagem66' /
.66/ 0
TagsIA660 6
;666 7
postagemExistente77 
.77 
CategoriaIA77 )
=77* +
postagem77, 4
.774 5
CategoriaIA775 @
;77@ A
await99 
	_contexto99 
.99 
SaveChangesAsync99 ,
(99, -
)99- .
;99. /
return:: 
postagemExistente:: $
;::$ %
};; 	
public== 
async== 
Task== 
DeletarAsync== &
(==& '
long==' +
id==, .
)==. /
{>> 	
var?? 
postagem?? 
=?? 
await??  
	_contexto??! *
.??* +
	Postagens??+ 4
.??4 5
	FindAsync??5 >
(??> ?
id??? A
)??A B
;??B C
if@@ 
(@@ 
postagem@@ 
!=@@ 
null@@  
)@@  !
{AA 
	_contextoBB 
.BB 
	PostagensBB #
.BB# $
RemoveBB$ *
(BB* +
postagemBB+ 3
)BB3 4
;BB4 5
awaitCC 
	_contextoCC 
.CC  
SaveChangesAsyncCC  0
(CC0 1
)CC1 2
;CC2 3
}DD 
}EE 	
}FF 
}GG ”
PC:\Cursocs\BlogPessoal\BlogPessoal\Repositories\Interfaces\IUsuarioRepository.cs
	namespace 	
BlogPessoal
 
. 
Repositories "
." #

Interfaces# -
{ 
public 

	interface 
IUsuarioRepository '
{		 
Task 
< 
IEnumerable 
< 
Usuario  
>  !
>! "
BuscarTodosAsync# 3
(3 4
)4 5
;5 6
Task 
< 
Usuario 
? 
> 
BuscarPorIdAsync '
(' (
long( ,
id- /
)/ 0
;0 1
Task 
< 
Usuario 
? 
> !
BuscarPorUsuarioAsync ,
(, -
string- 3
usuarioEmail4 @
)@ A
;A B
Task 
< 
Usuario 
> 

CriarAsync  
(  !
Usuario! (
usuario) 0
)0 1
;1 2
Task 
< 
Usuario 
? 
> 
AtualizarAsync %
(% &
Usuario& -
usuario. 5
)5 6
;6 7
Task 
< 
bool 
> 
DeletarAsync 
(  
long  $
id% '
)' (
;( )
} 
} §	
MC:\Cursocs\BlogPessoal\BlogPessoal\Repositories\Interfaces\ITemaRepository.cs
	namespace 	
BlogPessoal
 
. 
Repositories "
." #

Interfaces# -
{ 
public 

	interface 
ITemaRepository $
{ 
Task 
< 
IEnumerable 
< 
Tema 
> 
> 
BuscarTodosAsync  0
(0 1
)1 2
;2 3
Task 
< 
Tema 
? 
> 
BuscarPorIdAsync $
($ %
long% )
id* ,
), -
;- .
Task		 
<		 
Tema		 
>		 

CriarAsync		 
(		 
Tema		 "
tema		# '
)		' (
;		( )
Task

 
<

 
Tema

 
>

 
AtualizarAsync

 !
(

! "
Tema

" &
tema

' +
)

+ ,
;

, -
Task 
DeletarAsync 
( 
long 
id !
)! "
;" #
} 
} €	
QC:\Cursocs\BlogPessoal\BlogPessoal\Repositories\Interfaces\IPostagemRepository.cs
	namespace 	
BlogPessoal
 
. 
Repositories "
." #

Interfaces# -
{ 
public 

	interface 
IPostagemRepository (
{ 
Task 
< 
IEnumerable 
< 
Postagem !
>! "
>" #
BuscarTodosAsync$ 4
(4 5
)5 6
;6 7
Task 
< 
Postagem 
? 
> 
BuscarPorIdAsync (
(( )
long) -
id. 0
)0 1
;1 2
Task		 
<		 
Postagem		 
>		 

CriarAsync		 !
(		! "
Postagem		" *
postagem		+ 3
)		3 4
;		4 5
Task

 
<

 
Postagem

 
?

 
>

 
AtualizarAsync

 &
(

& '
Postagem

' /
postagem

0 8
)

8 9
;

9 :
Task 
DeletarAsync 
( 
long 
id !
)! "
;" #
} 
} ‘A
-C:\Cursocs\BlogPessoal\BlogPessoal\Program.cs
var 
builder 
= 
WebApplication 
. 
CreateBuilder *
(* +
args+ /
)/ 0
;0 1
var 
connectionString 
= 
builder 
. 
Configuration ,
., -
GetConnectionString- @
(@ A
$strA T
)T U
;U V
builder 
. 
Services 
. 
AddDbContext 
< 
AppDbContext *
>* +
(+ ,
options, 3
=>4 6
options 
. 
UseMySql 
( 
connectionString %
,% &
ServerVersion' 4
.4 5

AutoDetect5 ?
(? @
connectionString@ P
)P Q
)Q R
)R S
;S T
builder 
. 
Services 
. 
	AddScoped 
< 
IPostagemRepository .
,. /
PostagemRepository0 B
>B C
(C D
)D E
;E F
builder 
. 
Services 
. 
	AddScoped 
< 
ITemaRepository *
,* +
TemaRepository, :
>: ;
(; <
)< =
;= >
builder 
. 
Services 
. 
	AddScoped 
< 
IUsuarioRepository -
,- .
UsuarioRepository/ @
>@ A
(A B
)B C
;C D
builder 
. 
Services 
. 
AddHttpClient 
( 
)  
;  !
builder 
. 
Services 
. 
	AddScoped 
< 

IIAService %
,% &
GeminiService' 4
>4 5
(5 6
)6 7
;7 8
builder 
. 
Services 
. 
	AddScoped 
< 
IAuthService '
,' (
AuthService) 4
>4 5
(5 6
)6 7
;7 8
builder 
. 
Services 
. 
AddCors 
( 
options  
=>! #
{   
options!! 
.!! 
	AddPolicy!! 
(!! 
$str!! )
,!!) *
policy!!+ 1
=>!!2 4
{"" 
policy## 
.## 
AllowAnyOrigin## 
(## 
)## 
.$$ 
AllowAnyMethod$$ 
($$ 
)$$ 
.%% 
AllowAnyHeader%% 
(%% 
)%% 
;%%  
}&& 
)&& 
;&& 
}'' 
)'' 
;'' 
var++ 
	jwtSecret++ 
=++ 
builder++ 
.++ 
Configuration++ %
[++% &
$str++& 2
]++2 3
??++4 6
$str++7 o
;++o p
var,, 
key,, 
=,, 	
Encoding,,
 
.,, 
ASCII,, 
.,, 
GetBytes,, !
(,,! "
	jwtSecret,," +
),,+ ,
;,,, -
builder-- 
.-- 
Services-- 
.-- 
AddAuthentication-- "
(--" #
options--# *
=>--+ -
{.. 
options// 
.// %
DefaultAuthenticateScheme// %
=//& '
JwtBearerDefaults//( 9
.//9 : 
AuthenticationScheme//: N
;//N O
options00 
.00 "
DefaultChallengeScheme00 "
=00# $
JwtBearerDefaults00% 6
.006 7 
AuthenticationScheme007 K
;00K L
}11 
)11 
.22 
AddJwtBearer22 
(22 
options22 
=>22 
{33 
options44 
.44  
RequireHttpsMetadata44  
=44! "
false44# (
;44( )
options55 
.55 
	SaveToken55 
=55 
true55 
;55 
options66 
.66 %
TokenValidationParameters66 %
=66& '
new66( +%
TokenValidationParameters66, E
{77 $
ValidateIssuerSigningKey88  
=88! "
true88# '
,88' (
IssuerSigningKey99 
=99 
new99  
SymmetricSecurityKey99 3
(993 4
key994 7
)997 8
,998 9
ValidateIssuer:: 
=:: 
false:: 
,:: 
ValidateAudience;; 
=;; 
false;;  
}<< 
;<< 
}== 
)== 
;== 
builder@@ 
.@@ 
Services@@ 
.@@ 
AddControllers@@ 
(@@  
)@@  !
;@@! "
builderAA 
.AA 
ServicesAA 
.AA #
AddEndpointsApiExplorerAA (
(AA( )
)AA) *
;AA* +
builderDD 
.DD 
ServicesDD 
.DD 
AddSwaggerGenDD 
(DD 
optionsDD &
=>DD' )
{EE 
optionsFF 
.FF 

SwaggerDocFF 
(FF 
$strFF 
,FF 
newFF  
OpenApiInfoFF! ,
{FF- .
TitleFF/ 4
=FF5 6
$strFF7 I
,FFI J
VersionFFK R
=FFS T
$strFFU Y
}FFZ [
)FF[ \
;FF\ ]
optionsHH 
.HH !
AddSecurityDefinitionHH !
(HH! "
$strHH" *
,HH* +
newHH, /!
OpenApiSecuritySchemeHH0 E
{II 
InJJ 

=JJ 
ParameterLocationJJ 
.JJ 
HeaderJJ %
,JJ% &
DescriptionKK 
=KK 
$strKK J
,KKJ K
NameLL 
=LL 
$strLL 
,LL 
TypeMM 
=MM 
SecuritySchemeTypeMM !
.MM! "
ApiKeyMM" (
,MM( )
BearerFormatNN 
=NN 
$strNN 
,NN 
SchemeOO 
=OO 
$strOO 
}PP 
)PP 
;PP 
optionsRR 
.RR "
AddSecurityRequirementRR "
(RR" #
newRR# &&
OpenApiSecurityRequirementRR' A
{SS 
{TT 	
newUU !
OpenApiSecuritySchemeUU %
{VV 
	ReferenceWW 
=WW 
newWW 
OpenApiReferenceWW  0
{XX 
TypeYY 
=YY 
ReferenceTypeYY (
.YY( )
SecuritySchemeYY) 7
,YY7 8
IdZZ 
=ZZ 
$strZZ !
}[[ 
}\\ 
,\\ 
Array]] 
.]] 
Empty]] 
<]] 
string]] 
>]] 
(]]  
)]]  !
}^^ 	
}__ 
)__ 
;__ 
}`` 
)`` 
;`` 
varbb 
appbb 
=bb 	
builderbb
 
.bb 
Buildbb 
(bb 
)bb 
;bb 
ifee 
(ee 
appee 
.ee 
Environmentee 
.ee 
IsDevelopmentee !
(ee! "
)ee" #
)ee# $
{ff 
appgg 
.gg 

UseSwaggergg 
(gg 
)gg 
;gg 
apphh 
.hh 
UseSwaggerUIhh 
(hh 
)hh 
;hh 
}ii 
appkk 
.kk 
UseHttpsRedirectionkk 
(kk 
)kk 
;kk 
appnn 
.nn 
UseCorsnn 
(nn 
$strnn 
)nn  
;nn  !
apprr 
.rr 
UseAuthenticationrr 
(rr 
)rr 
;rr 
appss 
.ss 
UseAuthorizationss 
(ss 
)ss 
;ss 
appvv 
.vv 
MapControllersvv 
(vv 
)vv 
;vv 
awaityy 
appyy 	
.yy	 

RunAsyncyy
 
(yy 
)yy 
;yy Ù
4C:\Cursocs\BlogPessoal\BlogPessoal\Models\Usuario.cs
	namespace 	
BlogPessoal
 
. 
Models 
{ 
public 

class 
Usuario 
{ 
[		 	
Key			 
]		 
[

 	
DatabaseGenerated

	 
(

 #
DatabaseGeneratedOption

 2
.

2 3
Identity

3 ;
)

; <
]

< =
[ 	
Required	 
( 
ErrorMessage 
=  
$str! ?
)? @
]@ A
public 
long 
? 
Id 
{ 
get 
; 
set "
;" #
}$ %
[ 	
Required	 
( 
ErrorMessage 
=  
$str! 8
)8 9
]9 :
[ 	
StringLength	 
( 
$num 
) 
] 
public 
string 
Nome 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
[ 	
Required	 
( 
ErrorMessage 
=  
$str! B
)B C
]C D
[ 	
EmailAddress	 
( 
ErrorMessage "
=# $
$str% 7
)7 8
]8 9
[ 	
StringLength	 
( 
$num 
) 
] 
public 
string 
UsuarioEmail "
{# $
get% (
;( )
set* -
;- .
}/ 0
=1 2
string3 9
.9 :
Empty: ?
;? @
[ 	
Required	 
( 
ErrorMessage 
=  
$str! 9
)9 :
]: ;
[ 	
StringLength	 
( 
$num 
, 
MinimumLength (
=) *
$num+ ,
,, -
ErrorMessage. :
=; <
$str= g
)g h
]h i
public 
string 
Senha 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 	
StringLength	 
( 
$num 
) 
] 
public 
string 
? 
Foto 
{ 
get !
;! "
set# &
;& '
}( )
[ 	
Required	 
] 
[ 	
StringLength	 
( 
$num 
) 
] 
public   
string   
Tipo   
{   
get    
;    !
set  " %
;  % &
}  ' (
=  ) *
$str  + 6
;  6 7
[## 	

JsonIgnore##	 
]## 
public$$ 
virtual$$ 
ICollection$$ "
<$$" #
Postagem$$# +
>$$+ ,
?$$, -
	Postagens$$. 7
{$$8 9
get$$: =
;$$= >
set$$? B
;$$B C
}$$D E
}%% 
}&& è
1C:\Cursocs\BlogPessoal\BlogPessoal\Models\Tema.cs
	namespace 	
BlogPessoal
 
. 
Models 
{ 
public 

class 
Tema 
{ 
[		 	
Key			 
]		 
[

 	
DatabaseGenerated

	 
(

 #
DatabaseGeneratedOption

 2
.

2 3
Identity

3 ;
)

; <
]

< =
[ 	
Required	 
( 
ErrorMessage 
=  
$str! ?
)? @
]@ A
public 
long 
? 
Id 
{ 
get 
; 
set "
;" #
}$ %
[ 	
Required	 
( 
ErrorMessage 
=  
$str! E
)E F
]F G
[ 	
StringLength	 
( 
$num 
) 
] 
public 
string 
	Descricao 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
[ 	

JsonIgnore	 
] 
public 
virtual 
ICollection "
<" #
Postagem# +
>+ ,
?, -
	Postagens. 7
{8 9
get: =
;= >
set? B
;B C
}D E
} 
} ˜
5C:\Cursocs\BlogPessoal\BlogPessoal\Models\Postagem.cs
	namespace 	
BlogPessoal
 
. 
Models 
{ 
public 

class 
Postagem 
{ 
[ 	
Key	 
] 
[		 	
DatabaseGenerated			 
(		 #
DatabaseGeneratedOption		 2
.		2 3
Identity		3 ;
)		; <
]		< =
[

 	
Required

	 
(

 
ErrorMessage

 
=

  
$str

! ?
)

? @
]

@ A
public 
long 
? 
Id 
{ 
get 
; 
set "
;" #
}$ %
[ 	
Required	 
( 
ErrorMessage 
=  
$str! :
): ;
]; <
[ 	
StringLength	 
( 
$num 
) 
] 
public 
string 
Titulo 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
[ 	
Required	 
( 
ErrorMessage 
=  
$str! 9
)9 :
]: ;
[ 	
StringLength	 
( 
$num 
) 
] 
public 
string 
Texto 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 	
DataType	 
( 
DataType 
. 
DateTime #
)# $
]$ %
public 
DateTime 
Data 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
DateTime- 5
.5 6
UtcNow6 <
;< =
public 
string 
? 
ResumoIA 
{  !
get" %
;% &
set' *
;* +
}, -
public 
string 
? 
TagsIA 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
? 
CategoriaIA "
{# $
get% (
;( )
set* -
;- .
}/ 0
[ 	

ForeignKey	 
( 
$str 
) 
] 
[   	
Required  	 
(   
ErrorMessage   
=    
$str  ! I
)  I J
]  J K
public!! 
long!! 
?!! 
TemaId!! 
{!! 
get!! !
;!!! "
set!!# &
;!!& '
}!!( )
public"" 
virtual"" 
Tema"" 
?"" 
Tema"" !
{""" #
get""$ '
;""' (
set"") ,
;"", -
}"". /
[%% 	

ForeignKey%%	 
(%% 
$str%% 
)%%  
]%%  !
[&& 	
Required&&	 
(&& 
ErrorMessage&& 
=&&  
$str&&! L
)&&L M
]&&M N
public'' 
long'' 
?'' 
	UsuarioId'' 
{''  
get''! $
;''$ %
set''& )
;'') *
}''+ ,
public(( 
virtual(( 
Usuario(( 
?(( 
Usuario((  '
{((( )
get((* -
;((- .
set((/ 2
;((2 3
}((4 5
})) 
}** †f
eC:\Cursocs\BlogPessoal\BlogPessoal\Migrations\20260518002942_CriarEstruturaComIA_E_Relacionamentos.cs
	namespace 	
BlogPessoal
 
. 

Migrations  
{ 
public

 

partial

 
class

 1
%CriarEstruturaComIA_E_Relacionamentos

 >
:

? @
	Migration

A J
{ 
	protected 
override 
void 
Up  "
(" #
MigrationBuilder# 3
migrationBuilder4 D
)D E
{ 	
migrationBuilder 
. 
AlterDatabase *
(* +
)+ ,
. 

Annotation 
( 
$str +
,+ ,
$str- 6
)6 7
;7 8
migrationBuilder 
. 
CreateTable (
(( )
name 
: 
$str 
, 
columns 
: 
table 
=> !
new" %
{ 
Id 
= 
table 
. 
Column %
<% &
long& *
>* +
(+ ,
type, 0
:0 1
$str2 :
,: ;
nullable< D
:D E
falseF K
)K L
. 

Annotation #
(# $
$str$ C
,C D(
MySqlValueGenerationStrategyE a
.a b
IdentityColumnb p
)p q
,q r
	Descricao 
= 
table  %
.% &
Column& ,
<, -
string- 3
>3 4
(4 5
type5 9
:9 :
$str; I
,I J
	maxLengthK T
:T U
$numV Y
,Y Z
nullable[ c
:c d
falsee j
)j k
. 

Annotation #
(# $
$str$ 3
,3 4
$str5 >
)> ?
} 
, 
constraints 
: 
table "
=># %
{ 
table 
. 

PrimaryKey $
($ %
$str% /
,/ 0
x1 2
=>3 5
x6 7
.7 8
Id8 :
): ;
;; <
} 
) 
. 

Annotation 
( 
$str +
,+ ,
$str- 6
)6 7
;7 8
migrationBuilder!! 
.!! 
CreateTable!! (
(!!( )
name"" 
:"" 
$str""  
,""  !
columns## 
:## 
table## 
=>## !
new##" %
{$$ 
Id%% 
=%% 
table%% 
.%% 
Column%% %
<%%% &
long%%& *
>%%* +
(%%+ ,
type%%, 0
:%%0 1
$str%%2 :
,%%: ;
nullable%%< D
:%%D E
false%%F K
)%%K L
.&& 

Annotation&& #
(&&# $
$str&&$ C
,&&C D(
MySqlValueGenerationStrategy&&E a
.&&a b
IdentityColumn&&b p
)&&p q
,&&q r
Nome'' 
='' 
table''  
.''  !
Column''! '
<''' (
string''( .
>''. /
(''/ 0
type''0 4
:''4 5
$str''6 D
,''D E
	maxLength''F O
:''O P
$num''Q T
,''T U
nullable''V ^
:''^ _
false''` e
)''e f
.(( 

Annotation(( #
(((# $
$str(($ 3
,((3 4
$str((5 >
)((> ?
,((? @
UsuarioEmail))  
=))! "
table))# (
.))( )
Column))) /
<))/ 0
string))0 6
>))6 7
())7 8
type))8 <
:))< =
$str))> L
,))L M
	maxLength))N W
:))W X
$num))Y \
,))\ ]
nullable))^ f
:))f g
false))h m
)))m n
.** 

Annotation** #
(**# $
$str**$ 3
,**3 4
$str**5 >
)**> ?
,**? @
Senha++ 
=++ 
table++ !
.++! "
Column++" (
<++( )
string++) /
>++/ 0
(++0 1
type++1 5
:++5 6
$str++7 E
,++E F
	maxLength++G P
:++P Q
$num++R U
,++U V
nullable++W _
:++_ `
false++a f
)++f g
.,, 

Annotation,, #
(,,# $
$str,,$ 3
,,,3 4
$str,,5 >
),,> ?
,,,? @
Foto-- 
=-- 
table--  
.--  !
Column--! '
<--' (
string--( .
>--. /
(--/ 0
type--0 4
:--4 5
$str--6 D
,--D E
	maxLength--F O
:--O P
$num--Q T
,--T U
nullable--V ^
:--^ _
true--` d
)--d e
... 

Annotation.. #
(..# $
$str..$ 3
,..3 4
$str..5 >
)..> ?
,..? @
Tipo// 
=// 
table//  
.//  !
Column//! '
<//' (
string//( .
>//. /
(/// 0
type//0 4
://4 5
$str//6 C
,//C D
	maxLength//E N
://N O
$num//P R
,//R S
nullable//T \
://\ ]
false//^ c
)//c d
.00 

Annotation00 #
(00# $
$str00$ 3
,003 4
$str005 >
)00> ?
}11 
,11 
constraints22 
:22 
table22 "
=>22# %
{33 
table44 
.44 

PrimaryKey44 $
(44$ %
$str44% 2
,442 3
x444 5
=>446 8
x449 :
.44: ;
Id44; =
)44= >
;44> ?
}55 
)55 
.66 

Annotation66 
(66 
$str66 +
,66+ ,
$str66- 6
)666 7
;667 8
migrationBuilder88 
.88 
CreateTable88 (
(88( )
name99 
:99 
$str99 !
,99! "
columns:: 
::: 
table:: 
=>:: !
new::" %
{;; 
Id<< 
=<< 
table<< 
.<< 
Column<< %
<<<% &
long<<& *
><<* +
(<<+ ,
type<<, 0
:<<0 1
$str<<2 :
,<<: ;
nullable<<< D
:<<D E
false<<F K
)<<K L
.== 

Annotation== #
(==# $
$str==$ C
,==C D(
MySqlValueGenerationStrategy==E a
.==a b
IdentityColumn==b p
)==p q
,==q r
Titulo>> 
=>> 
table>> "
.>>" #
Column>># )
<>>) *
string>>* 0
>>>0 1
(>>1 2
type>>2 6
:>>6 7
$str>>8 F
,>>F G
	maxLength>>H Q
:>>Q R
$num>>S V
,>>V W
nullable>>X `
:>>` a
false>>b g
)>>g h
.?? 

Annotation?? #
(??# $
$str??$ 3
,??3 4
$str??5 >
)??> ?
,??? @
Texto@@ 
=@@ 
table@@ !
.@@! "
Column@@" (
<@@( )
string@@) /
>@@/ 0
(@@0 1
type@@1 5
:@@5 6
$str@@7 F
,@@F G
	maxLength@@H Q
:@@Q R
$num@@S W
,@@W X
nullable@@Y a
:@@a b
false@@c h
)@@h i
.AA 

AnnotationAA #
(AA# $
$strAA$ 3
,AA3 4
$strAA5 >
)AA> ?
,AA? @
DataBB 
=BB 
tableBB  
.BB  !
ColumnBB! '
<BB' (
DateTimeBB( 0
>BB0 1
(BB1 2
typeBB2 6
:BB6 7
$strBB8 E
,BBE F
nullableBBG O
:BBO P
falseBBQ V
)BBV W
,BBW X
ResumoIACC 
=CC 
tableCC $
.CC$ %
ColumnCC% +
<CC+ ,
stringCC, 2
>CC2 3
(CC3 4
typeCC4 8
:CC8 9
$strCC: D
,CCD E
nullableCCF N
:CCN O
trueCCP T
)CCT U
.DD 

AnnotationDD #
(DD# $
$strDD$ 3
,DD3 4
$strDD5 >
)DD> ?
,DD? @
TagsIAEE 
=EE 
tableEE "
.EE" #
ColumnEE# )
<EE) *
stringEE* 0
>EE0 1
(EE1 2
typeEE2 6
:EE6 7
$strEE8 B
,EEB C
nullableEED L
:EEL M
trueEEN R
)EER S
.FF 

AnnotationFF #
(FF# $
$strFF$ 3
,FF3 4
$strFF5 >
)FF> ?
,FF? @
CategoriaIAGG 
=GG  !
tableGG" '
.GG' (
ColumnGG( .
<GG. /
stringGG/ 5
>GG5 6
(GG6 7
typeGG7 ;
:GG; <
$strGG= G
,GGG H
nullableGGI Q
:GGQ R
trueGGS W
)GGW X
.HH 

AnnotationHH #
(HH# $
$strHH$ 3
,HH3 4
$strHH5 >
)HH> ?
,HH? @
TemaIdII 
=II 
tableII "
.II" #
ColumnII# )
<II) *
longII* .
>II. /
(II/ 0
typeII0 4
:II4 5
$strII6 >
,II> ?
nullableII@ H
:IIH I
falseIIJ O
)IIO P
,IIP Q
	UsuarioIdJJ 
=JJ 
tableJJ  %
.JJ% &
ColumnJJ& ,
<JJ, -
longJJ- 1
>JJ1 2
(JJ2 3
typeJJ3 7
:JJ7 8
$strJJ9 A
,JJA B
nullableJJC K
:JJK L
falseJJM R
)JJR S
}KK 
,KK 
constraintsLL 
:LL 
tableLL "
=>LL# %
{MM 
tableNN 
.NN 

PrimaryKeyNN $
(NN$ %
$strNN% 3
,NN3 4
xNN5 6
=>NN7 9
xNN: ;
.NN; <
IdNN< >
)NN> ?
;NN? @
tableOO 
.OO 

ForeignKeyOO $
(OO$ %
namePP 
:PP 
$strPP 9
,PP9 :
columnQQ 
:QQ 
xQQ  !
=>QQ" $
xQQ% &
.QQ& '
TemaIdQQ' -
,QQ- .
principalTableRR &
:RR& '
$strRR( /
,RR/ 0
principalColumnSS '
:SS' (
$strSS) -
,SS- .
onDeleteTT  
:TT  !
ReferentialActionTT" 3
.TT3 4
CascadeTT4 ;
)TT; <
;TT< =
tableUU 
.UU 

ForeignKeyUU $
(UU$ %
nameVV 
:VV 
$strVV ?
,VV? @
columnWW 
:WW 
xWW  !
=>WW" $
xWW% &
.WW& '
	UsuarioIdWW' 0
,WW0 1
principalTableXX &
:XX& '
$strXX( 2
,XX2 3
principalColumnYY '
:YY' (
$strYY) -
,YY- .
onDeleteZZ  
:ZZ  !
ReferentialActionZZ" 3
.ZZ3 4
CascadeZZ4 ;
)ZZ; <
;ZZ< =
}[[ 
)[[ 
.\\ 

Annotation\\ 
(\\ 
$str\\ +
,\\+ ,
$str\\- 6
)\\6 7
;\\7 8
migrationBuilder^^ 
.^^ 
CreateIndex^^ (
(^^( )
name__ 
:__ 
$str__ +
,__+ ,
table`` 
:`` 
$str`` "
,``" #
columnaa 
:aa 
$straa  
)aa  !
;aa! "
migrationBuildercc 
.cc 
CreateIndexcc (
(cc( )
namedd 
:dd 
$strdd .
,dd. /
tableee 
:ee 
$stree "
,ee" #
columnff 
:ff 
$strff #
)ff# $
;ff$ %
}gg 	
	protectedjj 
overridejj 
voidjj 
Downjj  $
(jj$ %
MigrationBuilderjj% 5
migrationBuilderjj6 F
)jjF G
{kk 	
migrationBuilderll 
.ll 
	DropTablell &
(ll& '
namemm 
:mm 
$strmm !
)mm! "
;mm" #
migrationBuilderoo 
.oo 
	DropTableoo &
(oo& '
namepp 
:pp 
$strpp 
)pp 
;pp 
migrationBuilderrr 
.rr 
	DropTablerr &
(rr& '
namess 
:ss 
$strss  
)ss  !
;ss! "
}tt 	
}uu 
}vv í
7C:\Cursocs\BlogPessoal\BlogPessoal\DTOs\UsuarioLogin.cs
	namespace 	
BlogPessoal
 
. 
DTOs 
{ 
public 

class 
UsuarioLogin 
{ 
[ 	
Required	 
( 
ErrorMessage 
=  
$str! ?
)? @
]@ A
public		 
long		 
?		 
Id		 
{		 
get		 
;		 
set		 "
;		" #
}		$ %
public 
string 
Nome 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
public 
string 
UsuarioEmail "
{# $
get% (
;( )
set* -
;- .
}/ 0
=1 2
string3 9
.9 :
Empty: ?
;? @
public 
string 
Senha 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
? 
Foto 
{ 
get !
;! "
set# &
;& '
}( )
public 
string 
Token 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
} 
}  
6C:\Cursocs\BlogPessoal\BlogPessoal\DTOs\ResultadoIA.cs
	namespace 	
BlogPessoal
 
. 
DTOs 
{ 
public 

class 
ResultadoIA 
{ 
public 
string 
Resumo 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
public 
string 
Tags 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
public 
string 
	Categoria 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
} 
}		 ∂	
7C:\Cursocs\BlogPessoal\BlogPessoal\Data\AppDbContext.cs
	namespace 	
BlogPessoal
 
. 
Data 
{ 
public 

class 
AppDbContext 
: 
	DbContext  )
{ 
public 
AppDbContext 
( 
DbContextOptions ,
<, -
AppDbContext- 9
>9 :
options; B
)B C
:D E
baseF J
(J K
optionsK R
)R S
{T U
}V W
public

 
DbSet

 
<

 
Postagem

 
>

 
	Postagens

 (
{

) *
get

+ .
;

. /
set

0 3
;

3 4
}

5 6
public 
DbSet 
< 
Tema 
> 
Temas  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 
DbSet 
< 
Usuario 
> 
Usuarios &
{' (
get) ,
;, -
set. 1
;1 2
}3 4
} 
} ∫@
CC:\Cursocs\BlogPessoal\BlogPessoal\Controllers\UsuarioController.cs
	namespace 	
BlogPessoal
 
. 
Controllers !
{ 
[ 
Route 

(
 
$str 
) 
] 
[ 
ApiController 
] 
public 

class 
UsuarioController "
:# $
ControllerBase% 3
{ 
private 
readonly 
IUsuarioRepository +
_repository, 7
;7 8
private 
readonly 
IAuthService %
_authService& 2
;2 3
public 
UsuarioController  
(  !
IUsuarioRepository! 3

repository4 >
,> ?
IAuthService@ L
authServiceM X
)X Y
{ 	
_repository 
= 

repository $
;$ %
_authService 
= 
authService &
;& '
} 	
[ 	
HttpGet	 
] 
[ 	
	Authorize	 
] 
public 
async 
Task 
< 
ActionResult &
<& '
IEnumerable' 2
<2 3
Usuario3 :
>: ;
>; <
>< =
GetAll> D
(D E
)E F
{ 	
var   
usuarios   
=   
await    
_repository  ! ,
.  , -
BuscarTodosAsync  - =
(  = >
)  > ?
;  ? @
return!! 
Ok!! 
(!! 
usuarios!! 
)!! 
;!!  
}"" 	
[%% 	
HttpGet%%	 
(%% 
$str%% 
)%% 
]%% 
[&& 	
	Authorize&&	 
]&& 
public'' 
async'' 
Task'' 
<'' 
ActionResult'' &
<''& '
Usuario''' .
>''. /
>''/ 0
GetById''1 8
(''8 9
long''9 =
id''> @
)''@ A
{(( 	
var)) 
usuario)) 
=)) 
await)) 
_repository))  +
.))+ ,
BuscarPorIdAsync)), <
())< =
id))= ?
)))? @
;))@ A
if** 
(** 
usuario** 
==** 
null** 
)**  
return**! '
NotFound**( 0
(**0 1
$str**1 M
)**M N
;**N O
return++ 
Ok++ 
(++ 
usuario++ 
)++ 
;++ 
},, 	
[// 	
HttpPost//	 
(// 
$str// 
)// 
]// 
[00 	
AllowAnonymous00	 
]00 
public11 
async11 
Task11 
<11 
ActionResult11 &
<11& '
Usuario11' .
>11. /
>11/ 0
	Cadastrar111 :
(11: ;
[11; <
FromBody11< D
]11D E
Usuario11F M
usuario11N U
)11U V
{22 	
try33 
{44 
var55 
novoUsuario55 
=55  !
await55" '
_authService55( 4
.554 5!
CadastrarUsuarioAsync555 J
(55J K
usuario55K R
)55R S
;55S T
if66 
(66 
novoUsuario66 
==66  "
null66# '
)66' (
{77 
return88 

BadRequest88 %
(88% &
$str88& _
)88_ `
;88` a
}99 
return;; 
CreatedAtAction;; &
(;;& '
nameof;;' -
(;;- .
GetById;;. 5
);;5 6
,;;6 7
new;;8 ;
{;;< =
id;;> @
=;;A B
novoUsuario;;C N
.;;N O
Id;;O Q
};;R S
,;;S T
novoUsuario;;U `
);;` a
;;;a b
}<< 
catch== 
(== 
	Exception== 
ex== 
)==  
{>> 
return?? 

StatusCode?? !
(??! "
$num??" %
,??% &
$"??' )
$str??) N
{??N O
ex??O Q
.??Q R
Message??R Y
}??Y Z
"??Z [
)??[ \
;??\ ]
}@@ 
}AA 	
[DD 	
HttpPostDD	 
(DD 
$strDD 
)DD 
]DD 
[EE 	
AllowAnonymousEE	 
]EE 
publicFF 
asyncFF 
TaskFF 
<FF 
ActionResultFF &
<FF& '
UsuarioLoginFF' 3
>FF3 4
>FF4 5
LoginFF6 ;
(FF; <
[FF< =
FromBodyFF= E
]FFE F
UsuarioLoginFFG S
usuarioLoginFFT `
)FF` a
{GG 	
tryHH 
{II 
varJJ  
respostaAutenticacaoJJ (
=JJ) *
awaitJJ+ 0
_authServiceJJ1 =
.JJ= >"
AutenticarUsuarioAsyncJJ> T
(JJT U
usuarioLoginJJU a
)JJa b
;JJb c
ifKK 
(KK  
respostaAutenticacaoKK (
==KK) +
nullKK, 0
)KK0 1
{LL 
returnMM 
UnauthorizedMM '
(MM' (
$strMM( M
)MMM N
;MMN O
}NN 
returnPP 
OkPP 
(PP  
respostaAutenticacaoPP .
)PP. /
;PP/ 0
}QQ 
catchRR 
(RR 
	ExceptionRR 
exRR 
)RR  
{SS 
returnTT 

StatusCodeTT !
(TT! "
$numTT" %
,TT% &
$"TT' )
$strTT) L
{TTL M
exTTM O
.TTO P
MessageTTP W
}TTW X
"TTX Y
)TTY Z
;TTZ [
}UU 
}VV 	
[YY 	
HttpPutYY	 
(YY 
$strYY 
)YY 
]YY 
[ZZ 	
	AuthorizeZZ	 
]ZZ 
public[[ 
async[[ 
Task[[ 
<[[ 
ActionResult[[ &
<[[& '
Usuario[[' .
>[[. /
>[[/ 0
Put[[1 4
([[4 5
long[[5 9
id[[: <
,[[< =
[[[> ?
FromBody[[? G
][[G H
Usuario[[I P
usuario[[Q X
)[[X Y
{\\ 	
if]] 
(]] 
id]] 
!=]] 
usuario]] 
.]] 
Id]]  
)]]  !
return]]" (

BadRequest]]) 3
(]]3 4
$str]]4 F
)]]F G
;]]G H
var__ 
usuarioAtualizado__ !
=__" #
await__$ )
_repository__* 5
.__5 6
AtualizarAsync__6 D
(__D E
usuario__E L
)__L M
;__M N
if`` 
(`` 
usuarioAtualizado`` !
==``" $
null``% )
)``) *
return``+ 1
NotFound``2 :
(``: ;
$str``; h
)``h i
;``i j
returnbb 
Okbb 
(bb 
usuarioAtualizadobb '
)bb' (
;bb( )
}cc 	
[ff 	

HttpDeleteff	 
(ff 
$strff 
)ff 
]ff 
[gg 	
	Authorizegg	 
(gg 
Rolesgg 
=gg 
$strgg "
)gg" #
]gg# $
publichh 
asynchh 
Taskhh 
<hh 
IActionResulthh '
>hh' (
Deletehh) /
(hh/ 0
longhh0 4
idhh5 7
)hh7 8
{ii 	
varjj 
deletadojj 
=jj 
awaitjj  
_repositoryjj! ,
.jj, -
DeletarAsyncjj- 9
(jj9 :
idjj: <
)jj< =
;jj= >
ifkk 
(kk 
!kk 
deletadokk 
)kk 
returnkk !
NotFoundkk" *
(kk* +
$strkk+ G
)kkG H
;kkH I
returnll 
	NoContentll 
(ll 
)ll 
;ll 
}mm 	
}nn 
}oo ˚(
@C:\Cursocs\BlogPessoal\BlogPessoal\Controllers\TemaController.cs
	namespace 	
BlogPessoal
 
. 
Controllers !
{ 
[ 
Route 

(
 
$str 
) 
] 
[		 
ApiController		 
]		 
[

 
	Authorize

 
]

 
public 

class 
TemaController 
:  !
ControllerBase" 0
{ 
private 
readonly 
ITemaRepository (
_repository) 4
;4 5
public 
TemaController 
( 
ITemaRepository -

repository. 8
)8 9
{ 	
_repository 
= 

repository $
;$ %
} 	
[ 	
HttpGet	 
] 
[ 	
AllowAnonymous	 
] 
public 
async 
Task 
< 
ActionResult &
<& '
IEnumerable' 2
<2 3
Tema3 7
>7 8
>8 9
>9 :
GetAll; A
(A B
)B C
{ 	
var 
temas 
= 
await 
_repository )
.) *
BuscarTodosAsync* :
(: ;
); <
;< =
return 
Ok 
( 
temas 
) 
; 
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
[ 	
AllowAnonymous	 
] 
public 
async 
Task 
< 
ActionResult &
<& '
Tema' +
>+ ,
>, -
GetById. 5
(5 6
long6 :
id; =
)= >
{   	
var!! 
tema!! 
=!! 
await!! 
_repository!! (
.!!( )
BuscarPorIdAsync!!) 9
(!!9 :
id!!: <
)!!< =
;!!= >
if"" 
("" 
tema"" 
=="" 
null"" 
)"" 
return"" $
NotFound""% -
(""- .
$str"". D
)""D E
;""E F
return## 
Ok## 
(## 
tema## 
)## 
;## 
}$$ 	
[(( 	
HttpPost((	 
](( 
public)) 
async)) 
Task)) 
<)) 
ActionResult)) &
<))& '
Tema))' +
>))+ ,
>)), -
Post)). 2
())2 3
[))3 4
FromBody))4 <
]))< =
Tema))> B
tema))C G
)))G H
{** 	
await++ 
_repository++ 
.++ 

CriarAsync++ (
(++( )
tema++) -
)++- .
;++. /
return,, 
CreatedAtAction,, "
(,," #
nameof,,# )
(,,) *
GetById,,* 1
),,1 2
,,,2 3
new,,4 7
{,,8 9
id,,: <
=,,= >
tema,,? C
.,,C D
Id,,D F
},,G H
,,,H I
tema,,J N
),,N O
;,,O P
}-- 	
[// 	
HttpPut//	 
]// 
public00 
async00 
Task00 
<00 
ActionResult00 &
<00& '
Tema00' +
>00+ ,
>00, -
Put00. 1
(001 2
[002 3
FromBody003 ;
]00; <
Tema00= A
tema00B F
)00F G
{11 	
var22 
temaAtualizado22 
=22  
await22! &
_repository22' 2
.222 3
AtualizarAsync223 A
(22A B
tema22B F
)22F G
;22G H
if33 
(33 
temaAtualizado33 
==33 !
null33" &
)33& '
return33( .
NotFound33/ 7
(337 8
$str338 ]
)33] ^
;33^ _
return44 
Ok44 
(44 
temaAtualizado44 $
)44$ %
;44% &
}55 	
[77 	

HttpDelete77	 
(77 
$str77 
)77 
]77 
public88 
async88 
Task88 
<88 
IActionResult88 '
>88' (
Delete88) /
(88/ 0
long880 4
id885 7
)887 8
{99 	
var;; 
tema;; 
=;; 
await;; 
_repository;; (
.;;( )
BuscarPorIdAsync;;) 9
(;;9 :
id;;: <
);;< =
;;;= >
if<< 
(<< 
tema<< 
==<< 
null<< 
)<< 
return<< $
NotFound<<% -
(<<- .
$str<<. Q
)<<Q R
;<<R S
await?? 
_repository?? 
.?? 
DeletarAsync?? *
(??* +
id??+ -
)??- .
;??. /
returnAA 
	NoContentAA 
(AA 
)AA 
;AA 
}BB 	
}CC 
}DD ùK
DC:\Cursocs\BlogPessoal\BlogPessoal\Controllers\PostagemController.cs
	namespace 	
BlogPessoal
 
. 
Controllers !
{		 
[

 
Route

 

(


 
$str

 
)

 
]

 
[ 
ApiController 
] 
[ 
	Authorize 
] 
public 

class 
PostagemController #
:$ %
ControllerBase& 4
{ 
private 
readonly 
IPostagemRepository ,
_repository- 8
;8 9
private 
readonly 

IIAService #

_iaService$ .
;. /
public 
PostagemController !
(! "
IPostagemRepository" 5

repository6 @
,@ A

IIAServiceB L
	iaServiceM V
)V W
{ 	
_repository 
= 

repository $
;$ %

_iaService 
= 
	iaService "
;" #
} 	
[ 	
HttpGet	 
] 
[ 	
AllowAnonymous	 
] 
public 
async 
Task 
< 
ActionResult &
<& '
IEnumerable' 2
<2 3
Postagem3 ;
>; <
>< =
>= >
GetAll? E
(E F
)F G
{ 	
var 
	postagens 
= 
await !
_repository" -
.- .
BuscarTodosAsync. >
(> ?
)? @
;@ A
return 
Ok 
( 
	postagens 
)  
;  !
} 	
[!! 	
HttpGet!!	 
(!! 
$str!! 
)!! 
]!! 
["" 	
AllowAnonymous""	 
]"" 
public## 
async## 
Task## 
<## 
ActionResult## &
<##& '
Postagem##' /
>##/ 0
>##0 1
GetById##2 9
(##9 :
long##: >
id##? A
)##A B
{$$ 	
var%% 
postagem%% 
=%% 
await%%  
_repository%%! ,
.%%, -
BuscarPorIdAsync%%- =
(%%= >
id%%> @
)%%@ A
;%%A B
if&& 
(&& 
postagem&& 
==&& 
null&&  
)&&  !
return&&" (
NotFound&&) 1
(&&1 2
$str&&2 L
)&&L M
;&&M N
return'' 
Ok'' 
('' 
postagem'' 
)'' 
;''  
}(( 	
[** 	
HttpGet**	 
(** 
$str** 
)** 
]** 
[++ 	
AllowAnonymous++	 
]++ 
public,, 
async,, 
Task,, 
<,, 
ActionResult,, &
<,,& '
IEnumerable,,' 2
<,,2 3
Postagem,,3 ;
>,,; <
>,,< =
>,,= >
GetByFiltro,,? J
(,,J K
[,,K L
	FromQuery,,L U
],,U V
long,,W [
?,,[ \
autor,,] b
,,,b c
[,,d e
	FromQuery,,e n
],,n o
long,,p t
?,,t u
tema,,v z
),,z {
{-- 	
var.. 
	postagens.. 
=.. 
await.. !
_repository.." -
...- .
BuscarTodosAsync... >
(..> ?
)..? @
;..@ A
if00 
(00 
autor00 
.00 
HasValue00 
)00 
{11 
	postagens22 
=22 
	postagens22 %
.22% &
Where22& +
(22+ ,
p22, -
=>22. 0
p221 2
.222 3
	UsuarioId223 <
==22= ?
autor22@ E
.22E F
Value22F K
)22K L
;22L M
}33 
if55 
(55 
tema55 
.55 
HasValue55 
)55 
{66 
	postagens77 
=77 
	postagens77 %
.77% &
Where77& +
(77+ ,
p77, -
=>77. 0
p771 2
.772 3
TemaId773 9
==77: <
tema77= A
.77A B
Value77B G
)77G H
;77H I
}88 
return:: 
Ok:: 
(:: 
	postagens:: 
)::  
;::  !
};; 	
[?? 	
HttpPost??	 
]?? 
public@@ 
async@@ 
Task@@ 
<@@ 
ActionResult@@ &
<@@& '
Postagem@@' /
>@@/ 0
>@@0 1
Post@@2 6
(@@6 7
[@@7 8
FromBody@@8 @
]@@@ A
Postagem@@B J
postagem@@K S
)@@S T
{AA 	
tryBB 
{CC 
varEE 
resultadoIAEE 
=EE  !
awaitEE" '

_iaServiceEE( 2
.EE2 3
GerarResumoAsyncEE3 C
(EEC D
postagemEED L
.EEL M
TextoEEM R
)EER S
;EES T
postagemHH 
.HH 
ResumoIAHH !
=HH" #
resultadoIAHH$ /
.HH/ 0
ResumoHH0 6
;HH6 7
postagemII 
.II 
TagsIAII 
=II  !
resultadoIAII" -
.II- .
TagsII. 2
;II2 3
postagemJJ 
.JJ 
CategoriaIAJJ $
=JJ% &
resultadoIAJJ' 2
.JJ2 3
	CategoriaJJ3 <
;JJ< =
varMM 
novaPostagemMM  
=MM! "
awaitMM# (
_repositoryMM) 4
.MM4 5

CriarAsyncMM5 ?
(MM? @
postagemMM@ H
)MMH I
;MMI J
returnNN 
CreatedAtActionNN &
(NN& '
nameofNN' -
(NN- .
GetByIdNN. 5
)NN5 6
,NN6 7
newNN8 ;
{NN< =
idNN> @
=NNA B
novaPostagemNNC O
.NNO P
IdNNP R
}NNS T
,NNT U
novaPostagemNNV b
)NNb c
;NNc d
}OO 
catchPP 
(PP 
	ExceptionPP 
exPP 
)PP  
{QQ 
returnRR 

StatusCodeRR !
(RR! "
$numRR" %
,RR% &
$"RR' )
$strRR) O
{RRO P
exRRP R
.RRR S
MessageRRS Z
}RRZ [
"RR[ \
)RR\ ]
;RR] ^
}SS 
}TT 	
[VV 	
HttpPutVV	 
(VV 
$strVV 
)VV 
]VV 
publicWW 
asyncWW 
TaskWW 
<WW 
ActionResultWW &
<WW& '
PostagemWW' /
>WW/ 0
>WW0 1
PutWW2 5
(WW5 6
longWW6 :
idWW; =
,WW= >
[WW? @
FromBodyWW@ H
]WWH I
PostagemWWJ R
postagemWWS [
)WW[ \
{XX 	
ifYY 
(YY 
idYY 
!=YY 
postagemYY 
.YY 
IdYY !
)YY! "
returnYY# )

BadRequestYY* 4
(YY4 5
$strYY5 G
)YYG H
;YYH I
var\\ 
resultadoIA\\ 
=\\ 
await\\ #

_iaService\\$ .
.\\. /
GerarResumoAsync\\/ ?
(\\? @
postagem\\@ H
.\\H I
Texto\\I N
)\\N O
;\\O P
postagem]] 
.]] 
ResumoIA]] 
=]] 
resultadoIA]]  +
.]]+ ,
Resumo]], 2
;]]2 3
postagem^^ 
.^^ 
TagsIA^^ 
=^^ 
resultadoIA^^ )
.^^) *
Tags^^* .
;^^. /
postagem__ 
.__ 
CategoriaIA__  
=__! "
resultadoIA__# .
.__. /
	Categoria__/ 8
;__8 9
varaa 
postagemAtualizadaaa "
=aa# $
awaitaa% *
_repositoryaa+ 6
.aa6 7
AtualizarAsyncaa7 E
(aaE F
postagemaaF N
)aaN O
;aaO P
ifbb 
(bb 
postagemAtualizadabb "
==bb# %
nullbb& *
)bb* +
returnbb, 2
NotFoundbb3 ;
(bb; <
$strbb< e
)bbe f
;bbf g
returndd 
Okdd 
(dd 
postagemAtualizadadd (
)dd( )
;dd) *
}ee 	
[gg 	

HttpDeletegg	 
(gg 
$strgg 
)gg 
]gg 
publichh 
asynchh 
Taskhh 
<hh 
IActionResulthh '
>hh' (
Deletehh) /
(hh/ 0
longhh0 4
idhh5 7
)hh7 8
{ii 	
varjj 
postagemjj 
=jj 
awaitjj  
_repositoryjj! ,
.jj, -
BuscarPorIdAsyncjj- =
(jj= >
idjj> @
)jj@ A
;jjA B
ifkk 
(kk 
postagemkk 
==kk 
nullkk  
)kk  !
returnkk" (
NotFoundkk) 1
(kk1 2
$strkk2 L
)kkL M
;kkM N
awaitmm 
_repositorymm 
.mm 
DeletarAsyncmm *
(mm* +
idmm+ -
)mm- .
;mm. /
returnnn 
	NoContentnn 
(nn 
)nn 
;nn 
}oo 	
}pp 
}qq ⁄
>C:\Cursocs\BlogPessoal\BlogPessoal\Controllers\IAController.cs
	namespace 	
BlogPessoal
 
. 
Controllers !
{ 
[		 
Route		 

(		
 
$str		 
)		 
]		 
[

 
ApiController

 
]

 
public 

class 
IAController 
: 
ControllerBase  .
{ 
private 
readonly 

IIAService #

_iaService$ .
;. /
public 
IAController 
( 

IIAService &
	iaService' 0
)0 1
{ 	

_iaService 
= 
	iaService "
;" #
} 	
[ 	
HttpPost	 
( 
$str 
) 
] 
public 
async 
Task 
< 
ActionResult &
<& '
ResultadoIA' 2
>2 3
>3 4
Resumir5 <
(< =
[= >
FromBody> F
]F G
RequestTextoH T
requestU \
)\ ]
{ 	
if 
( 
string 
. 
IsNullOrWhiteSpace )
() *
request* 1
.1 2
Texto2 7
)7 8
)8 9
{ 
return 

BadRequest !
(! "
$str" O
)O P
;P Q
} 
var 
	resultado 
= 
await !

_iaService" ,
., -
GerarResumoAsync- =
(= >
request> E
.E F
TextoF K
)K L
;L M
return 
Ok 
( 
	resultado 
)  
;  !
}   	
}!! 
public$$ 

class$$ 
RequestTexto$$ 
{%% 
public&& 
string&& 
Texto&& 
{&& 
get&& !
;&&! "
set&&# &
;&&& '
}&&( )
=&&* +
string&&, 2
.&&2 3
Empty&&3 8
;&&8 9
}'' 
}(( 