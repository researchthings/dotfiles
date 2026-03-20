###############################################################################
# 1) OH-MY-ZSH BASE CONFIG
###############################################################################
# The path to your Oh My Zsh installation folder.
export ZSH="$HOME/.oh-my-zsh"

###############################################################################
# 2) OH-MY-ZSH THEME CONFIG
###############################################################################
# Set the name of the theme to load. If set to "random", a random theme is used.
# You can see a list of themes in $ZSH/themes/, or check the wiki:
# https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="risto"

###############################################################################
# 3) OH-MY-ZSH AUTO-UPDATE CONFIG
###############################################################################
# You can choose how Oh My Zsh should handle self-updates:
#   - "disabled": never update
#   - "auto": update without asking (default below)
#   - "reminder": just remind you when an update is due
zstyle ':omz:update' mode auto      # update automatically without asking

# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode reminder  # just remind me to update

# Uncomment the following line to change the frequency (in days) between auto-updates.
# zstyle ':omz:update' frequency 13

###############################################################################
# 4) ADDITIONAL OH-MY-ZSH CONFIG OPTIONS
###############################################################################
# Uncomment to use case-sensitive completion:
# CASE_SENSITIVE="true"

# Uncomment to use hyphen-insensitive completion:
# HYPHEN_INSENSITIVE="true"

# Uncomment to disable colors in 'ls':
# DISABLE_LS_COLORS="true"

# Uncomment to disable auto-setting terminal titles:
# DISABLE_AUTO_TITLE="true"

# Uncomment to enable command auto-correction:
# ENABLE_CORRECTION="true"

# Show red dots or a custom string while waiting for completion:
COMPLETION_WAITING_DOTS="true"

# Uncomment if your paste of URLs or text gets garbled:
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment to skip marking untracked files in VCS as dirty (performance boost):
# DISABLE_UNTRACKED_FILES_DIRTY="true"

###############################################################################
# 5) HISTORICAL STAMPS / HISTORY
###############################################################################
# Format of timestamps in the command history.
# Accepted: "mm/dd/yyyy", "dd.mm.yyyy", "yyyy-mm-dd", or custom strftime format
HIST_STAMPS="%Y-%m-%d %T"

###############################################################################
# 6) WHICH OH-MY-ZSH PLUGINS TO LOAD
###############################################################################
# Each plugin typically adds aliases, functions, or completions.
# See the official plugins list in $ZSH/plugins/.
plugins=(
    git
    github
    colored-man-pages
    colorize
    pip
    python
    brew
    macos
    man
    # zsh-completions
    iterm2
    web-search
    jsontools
    macports
    node
    sudo
    thor
    gradle-completion
)

# For zsh-completions plugin to work correctly, we need to extend fpath.
# First do this: https://github.com/zsh-users/zsh-completions/#oh-my-zsh
# fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src
# autoload -U compinit && compinit

###############################################################################
# 7) LOAD THE MAIN OH-MY-ZSH FRAMEWORK
###############################################################################
source "$ZSH/oh-my-zsh.sh"

###############################################################################
# 8) ZSH SYNTAX HIGHLIGHTING
###############################################################################
# This is a manual source of zsh-syntax-highlighting from a custom path.
# Typically, you either load it as a plugin or source it directly, not both.
# First do this: https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/INSTALL.md
source "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"  # altered

###############################################################################
# 9) CUSTOM ALIASES
###############################################################################
# Simple example: Overriding `ls` with the `lsd` command, grouping directories first.
# alias ls="lsd --group-dirs=first"
alias ls="lsd --color=auto --group-dirs=first"

# Directory listings in various human readable formats:
alias l="ls -lh"
alias ll="ls -lAh"

# Use GNU grep instead of the default grep (on macOS, for instance, ggrep is installed separately)
alias grep="ggrep"

# Some shorter quick commands:
alias ss="sudo su"        # Elevate to root shell quickly
alias c='clear'           # Clear the screen
alias cl='clear && ls -lh'
alias cll='clear && ls -lAh'
alias x='exit'            # Exit the session
alias v="vim"             # Open Vim quickly

# Sorting IP addresses by ascending order - one IP per row:
alias sip="sort -t '.' -k1,1n -k2,2n -k3,3n -k4,4n"             # sort
alias sipu="sort -t '.' -k1,1n -k2,2n -k3,3n -k4,4n | uniq"     # sort and uniq
alias sipc="sort -t '.' -k1,1n -k2,2n -k3,3n -k4,4n | uniq -c"  # sort and count uniqs

# Quickly transform text to lower/upper case via awk:
alias awklow="awk '{print tolower(\$0)}'"
alias awkhigh="awk '{print toupper(\$0)}'"

# Regex-based grep aliases for extracting specific data from text:
alias grepmd5="grep -Po '\b[0-9A-Fa-f]{32}\b'"
alias grepsha1="grep -Po '\b[0-9A-Fa-f]{40}\b'"
alias grepsha256="grep -Po '\b[0-9A-Fa-f]{64}\b'"
alias grepdom="grep -Po '\b(([a-z0-9\-]{2,}\[?\.\]?)+(aaa|aarp|abb|abbott|abbvie|abc|able|abogado|abudhabi|ac|academy|accenture|accountant|accountants|aco|actor|ad|ads|adult|ae|aeg|aero|aetna|af|afl|africa|ag|agakhan|agency|ai|aig|airbus|airforce|airtel|akdn|al|alibaba|alipay|allfinanz|allstate|ally|alsace|alstom|am|amazon|americanexpress|americanfamily|amex|amfam|amica|amsterdam|analytics|android|anquan|anz|ao|aol|apartments|app|apple|aq|aquarelle|ar|arab|aramco|archi|army|arpa|art|arte|as|asda|asia|associates|at|athleta|attorney|au|auction|audi|audible|audio|auspost|author|auto|autos|avianca|aw|aws|ax|axa|az|azure|ba|baby|baidu|banamex|band|bank|bar|barcelona|barclaycard|barclays|barefoot|bargains|baseball|basketball|bauhaus|bayern|bb|bbc|bbt|bbva|bcg|bcn|bd|be|beats|beauty|beer|bentley|berlin|best|bestbuy|bet|bf|bg|bh|bharti|bi|bible|bid|bike|bing|bingo|bio|biz|bj|black|blackfriday|blockbuster|blog|bloomberg|blue|bm|bms|bmw|bn|bnpparibas|bo|boats|boehringer|bofa|bom|bond|boo|book|booking|bosch|bostik|boston|bot|boutique|box|br|bradesco|bridgestone|broadway|broker|brother|brussels|bs|bt|build|builders|business|buy|buzz|bv|bw|by|bz|bzh|ca|cab|cafe|cal|call|calvinklein|cam|camera|camp|canon|capetown|capital|capitalone|car|caravan|cards|care|career|careers|cars|casa|case|cash|casino|cat|catering|catholic|cba|cbn|cbre|cc|cd|center|ceo|cern|cf|cfa|cfd|cg|ch|chanel|channel|charity|chase|chat|cheap|chintai|christmas|chrome|church|ci|cipriani|circle|cisco|citadel|citi|citic|city|ck|cl|claims|cleaning|click|clinic|clinique|clothing|cloud|club|clubmed|cm|cn|co|coach|codes|coffee|college|cologne|com|commbank|community|company|compare|computer|comsec|condos|construction|consulting|contact|contractors|cooking|cool|coop|corsica|country|coupon|coupons|courses|cpa|cr|credit|creditcard|creditunion|cricket|crown|crs|cruise|cruises|cu|cuisinella|cv|cw|cx|cy|cymru|cyou|cz|dabur|dad|dance|data|date|dating|datsun|day|dclk|dds|de|deal|dealer|deals|degree|delivery|dell|deloitte|delta|democrat|dental|dentist|desi|design|dev|dhl|diamonds|diet|digital|direct|directory|discount|discover|dish|diy|dj|dk|dm|dnp|do|docs|doctor|dog|domains|dot|download|drive|dtv|dubai|dunlop|dupont|durban|dvag|dvr|dz|earth|eat|ec|eco|edeka|edu|education|ee|eg|email|emerck|energy|engineer|engineering|enterprises|epson|equipment|er|ericsson|erni|es|esq|estate|et|eu|eurovision|eus|events|exchange|expert|exposed|express|extraspace|fage|fail|fairwinds|faith|family|fan|fans|farm|farmers|fashion|fast|fedex|feedback|ferrari|ferrero|fi|fidelity|fido|film|final|finance|financial|fire|firestone|firmdale|fish|fishing|fit|fitness|fj|fk|flickr|flights|flir|florist|flowers|fly|fm|fo|foo|food|football|ford|forex|forsale|forum|foundation|fox|fr|free|fresenius|frl|frogans|frontier|ftr|fujitsu|fun|fund|furniture|futbol|fyi|ga|gal|gallery|gallo|gallup|game|games|gap|garden|gay|gb|gbiz|gd|gdn|ge|gea|gent|genting|george|gf|gg|ggee|gh|gi|gift|gifts|gives|giving|gl|glass|gle|global|globo|gm|gmail|gmbh|gmo|gmx|gn|godaddy|gold|goldpoint|golf|goo|goodyear|goog|google|gop|got|gov|gp|gq|gr|grainger|graphics|gratis|green|gripe|grocery|group|gs|gt|gu|guardian|gucci|guge|guide|guitars|guru|gw|gy|hair|hamburg|hangout|haus|hbo|hdfc|hdfcbank|health|healthcare|help|helsinki|here|hermes|hiphop|hisamitsu|hitachi|hiv|hk|hkt|hm|hn|hockey|holdings|holiday|homedepot|homegoods|homes|homesense|honda|horse|hospital|host|hosting|hot|hotels|hotmail|house|how|hr|hsbc|ht|hu|hughes|hyatt|hyundai|ibm|icbc|ice|icu|id|ie|ieee|ifm|ikano|il|im|imamat|imdb|immo|immobilien|in|inc|industries|infiniti|info|ing|ink|institute|insurance|insure|int|international|intuit|investments|io|ipiranga|iq|ir|irish|is|ismaili|ist|istanbul|it|itau|itv|jaguar|java|jcb|je|jeep|jetzt|jewelry|jio|jll|jm|jmp|jnj|jo|jobs|joburg|jot|joy|jp|jpmorgan|jprs|juegos|juniper|kaufen|kddi|ke|kerryhotels|kerrylogistics|kerryproperties|kfh|kg|kh|ki|kia|kids|kim|kindle|kitchen|kiwi|km|kn|koeln|komatsu|kosher|kp|kpmg|kpn|kr|krd|kred|kuokgroup|kw|ky|kyoto|kz|la|lacaixa|lamborghini|lamer|lancaster|land|landrover|lanxess|lasalle|lat|latino|latrobe|law|lawyer|lb|lc|lds|lease|leclerc|lefrak|legal|lego|lexus|lgbt|li|lidl|life|lifeinsurance|lifestyle|lighting|like|lilly|limited|limo|lincoln|link|lipsy|live|living|lk|llc|llp|loan|loans|locker|locus|lol|london|lotte|lotto|love|lpl|lplfinancial|lr|ls|lt|ltd|ltda|lu|lundbeck|luxe|luxury|lv|ly|ma|madrid|maif|maison|makeup|man|management|mango|map|market|marketing|markets|marriott|marshalls|mattel|mba|mc|mckinsey|md|me|med|media|meet|melbourne|meme|memorial|men|menu|merckmsd|mg|mh|miami|microsoft|mil|mini|mint|mit|mitsubishi|mk|ml|mlb|mls|mm|mma|mn|mo|mobi|mobile|moda|moe|moi|mom|monash|money|monster|mormon|mortgage|moscow|moto|motorcycles|mov|movie|mp|mq|mr|ms|msd|mt|mtn|mtr|mu|museum|music|mv|mw|mx|my|mz|na|nab|nagoya|name|natura|navy|nba|nc|ne|nec|net|netbank|netflix|network|neustar|new|news|next|nextdirect|nexus|nf|nfl|ng|ngo|nhk|ni|nico|nike|nikon|ninja|nissan|nissay|nl|no|nokia|norton|now|nowruz|nowtv|np|nr|nra|nrw|ntt|nu|nyc|nz|obi|observer|office|okinawa|olayan|olayangroup|ollo|om|omega|one|ong|onl|online|ooo|open|oracle|orange|org|organic|origins|osaka|otsuka|ott|ovh|pa|page|panasonic|paris|pars|partners|parts|party|pay|pccw|pe|pet|pf|pfizer|pg|ph|pharmacy|phd|philips|phone|photo|photography|photos|physio|pics|pictet|pictures|pid|pin|ping|pink|pioneer|pizza|pk|pl|place|play|playstation|plumbing|plus|pm|pn|pnc|pohl|poker|politie|porn|post|pr|pramerica|praxi|press|prime|pro|prod|productions|prof|progressive|promo|properties|property|protection|pru|prudential|ps|pt|pub|pw|pwc|py|qa|qpon|quebec|quest|racing|radio|re|read|realestate|realtor|realty|recipes|red|redstone|redumbrella|rehab|reise|reisen|reit|reliance|ren|rent|rentals|repair|report|republican|rest|restaurant|review|reviews|rexroth|rich|richardli|ricoh|ril|rio|rip|ro|rocks|rodeo|rogers|room|rs|rsvp|ru|rugby|ruhr|run|rw|rwe|ryukyu|sa|saarland|safe|safety|sakura|sale|salon|samsclub|samsung|sandvik|sandvikcoromant|sanofi|sap|sarl|sas|save|saxo|sb|sbi|sbs|sc|scb|schaeffler|schmidt|scholarships|school|schule|schwarz|science|scot|sd|se|search|seat|secure|security|seek|select|sener|services|seven|sew|sex|sexy|sfr|sg|sh|shangrila|sharp|shaw|shell|shia|shiksha|shoes|shop|shopping|shouji|show|si|silk|sina|singles|site|sj|sk|ski|skin|sky|skype|sl|sling|sm|smart|smile|sn|sncf|so|soccer|social|softbank|software|sohu|solar|solutions|song|sony|soy|spa|space|sport|spot|sr|srl|ss|st|stada|staples|star|statebank|statefarm|stc|stcgroup|stockholm|storage|store|stream|studio|study|style|su|sucks|supplies|supply|support|surf|surgery|suzuki|sv|swatch|swiss|sx|sy|sydney|systems|sz|tab|taipei|talk|taobao|target|tatamotors|tatar|tattoo|tax|taxi|tc|tci|td|tdk|team|tech|technology|tel|temasek|tennis|teva|tf|tg|th|thd|theater|theatre|tiaa|tickets|tienda|tips|tires|tirol|tj|tjmaxx|tjx|tk|tkmaxx|tl|tm|tmall|tn|to|today|tokyo|tools|top|toray|toshiba|total|tours|town|toyota|toys|tr|trade|trading|training|travel|travelers|travelersinsurance|trust|trv|tt|tube|tui|tunes|tushu|tv|tvs|tw|tz|ua|ubank|ubs|ug|uk|unicom|university|uno|uol|ups|us|uy|uz|va|vacations|vana|vanguard|vc|ve|vegas|ventures|verisign|versicherung|vet|vg|vi|viajes|video|vig|viking|villas|vin|vip|virgin|visa|vision|viva|vivo|vlaanderen|vn|vodka|volvo|vote|voting|voto|voyage|vu|wales|walmart|walter|wang|wanggou|watch|watches|weather|weatherchannel|webcam|weber|website|wed|wedding|weibo|weir|wf|whoswho|wien|wiki|williamhill|win|windows|wine|winners|wme|wolterskluwer|woodside|work|works|world|wow|ws|wtc|wtf|xbox|xerox|xihuan|xin|xn--11b4c3d|xn--1ck2e1b|xn--1qqw23a|xn--2scrj9c|xn--30rr7y|xn--3bst00m|xn--3ds443g|xn--3e0b707e|xn--3hcrj9c|xn--3pxu8k|xn--42c2d9a|xn--45br5cyl|xn--45brj9c|xn--45q11c|xn--4dbrk0ce|xn--4gbrim|xn--54b7fta0cc|xn--55qw42g|xn--55qx5d|xn--5su34j936bgsg|xn--5tzm5g|xn--6frz82g|xn--6qq986b3xl|xn--80adxhks|xn--80ao21a|xn--80aqecdr1a|xn--80asehdb|xn--80aswg|xn--8y0a063a|xn--90a3ac|xn--90ae|xn--90ais|xn--9dbq2a|xn--9et52u|xn--9krt00a|xn--b4w605ferd|xn--bck1b9a5dre4c|xn--c1avg|xn--c2br7g|xn--cck2b3b|xn--cckwcxetd|xn--cg4bki|xn--clchc0ea0b2g2a9gcd|xn--czr694b|xn--czrs0t|xn--czru2d|xn--d1acj3b|xn--d1alf|xn--e1a4c|xn--eckvdtc9d|xn--efvy88h|xn--fct429k|xn--fhbei|xn--fiq228c5hs|xn--fiq64b|xn--fiqs8s|xn--fiqz9s|xn--fjq720a|xn--flw351e|xn--fpcrj9c3d|xn--fzc2c9e2c|xn--fzys8d69uvgm|xn--g2xx48c|xn--gckr3f0f|xn--gecrj9c|xn--gk3at1e|xn--h2breg3eve|xn--h2brj9c|xn--h2brj9c8c|xn--hxt814e|xn--i1b6b1a6a2e|xn--imr513n|xn--io0a7i|xn--j1aef|xn--j1amh|xn--j6w193g|xn--jlq480n2rg|xn--jvr189m|xn--kcrx77d1x4a|xn--kprw13d|xn--kpry57d|xn--kput3i|xn--l1acc|xn--lgbbat1ad8j|xn--mgb9awbf|xn--mgba3a3ejt|xn--mgba3a4f16a|xn--mgba7c0bbn0a|xn--mgbaam7a8h|xn--mgbab2bd|xn--mgbah1a3hjkrd|xn--mgbai9azgqp6j|xn--mgbayh7gpa|xn--mgbbh1a|xn--mgbbh1a71e|xn--mgbc0a9azcg|xn--mgbca7dzdo|xn--mgbcpq6gpa1a|xn--mgberp4a5d4ar|xn--mgbgu82a|xn--mgbi4ecexp|xn--mgbpl2fh|xn--mgbt3dhd|xn--mgbtx2b|xn--mgbx4cd0ab|xn--mix891f|xn--mk1bu44c|xn--mxtq1m|xn--ngbc5azd|xn--ngbe9e0a|xn--ngbrx|xn--node|xn--nqv7f|xn--nqv7fs00ema|xn--nyqy26a|xn--o3cw4h|xn--ogbpf8fl|xn--otu796d|xn--p1acf|xn--p1ai|xn--pgbs0dh|xn--pssy2u|xn--q7ce6a|xn--q9jyb4c|xn--qcka1pmc|xn--qxa6a|xn--qxam|xn--rhqv96g|xn--rovu88b|xn--rvc1e0am3e|xn--s9brj9c|xn--ses554g|xn--t60b56a|xn--tckwe|xn--tiq49xqyj|xn--unup4y|xn--vermgensberater-ctb|xn--vermgensberatung-pwb|xn--vhquv|xn--vuq861b|xn--w4r85el8fhu5dnra|xn--w4rs40l|xn--wgbh1c|xn--wgbl6a|xn--xhq521b|xn--xkc2al3hye2a|xn--xkc2dl3a5ee0h|xn--y9a3aq|xn--yfro4i67o|xn--ygbi2ammx|xn--zfr164b|xxx|xyz|yachts|yahoo|yamaxun|yandex|ye|yodobashi|yoga|yokohama|you|youtube|yt|yun|za|zappos|zara|zero|zip|zm|zone|zuerich|zw))\b'"
alias grepemail="grep -Po '\b[A-Za-z0-9\.\-_=]{1,}@[A-Za-z0-9\.\-_=]{1,}\b'"
alias grepipall="sed 's/\\[\\.\\]/\\./g' | grep -Po '\b(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\b'" # all IPs regardless of reservations
alias grepip="sed 's/\\[\\.\\]/\\./g' | grep -Po '\b(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\b' | grep -v 255.255.255.255 | grepcidr -v 0.0.0.0/8 | grepcidr -v 10.0.0.0/8 | grepcidr -v 100.64.0.0/10 | grepcidr -v 127.0.0.0/8 | grepcidr -v 169.254.0.0/16 | grepcidr -v 172.16.0.0/12 | grepcidr -v 192.0.0.0/24 | grepcidr -v 192.0.0.0/29 | grepcidr -v 192.0.2.0/24 | grepcidr -v 192.88.99.0/24 | grepcidr -v 192.168.0.0/16 | grepcidr -v 198.18.0.0/15 | grepcidr -v 198.51.100.0/24 | grepcidr -v 203.0.113.0/24 | grepcidr -v 224.0.0.0/4 | grepcidr -v 240.0.0.0/4" # only legitimate, non-reserved IPs
alias grepcidrspace="grep -Po '\b(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)+\/([0-9]|[12][0-9]|3[012])\b'"
alias grepfilename="grep -Po '\b([A-Za-z0-9-_\.]+\.(ade|adp|app|asp|bas|bat|cab|cer|chm|cmd|cnt|com|cpl|crt|csh|der|diagcab|dll|doc|docx|exe|fxp|gadget|gif|grp|hlp|hpj|hta|htm|html|inf|ins|isp|its|jar|jnlp|jpg|js|jse|ksh|lnk|mad|maf|mag|mam|maq|mar|mas|mat|mau|mav|maw|mcf|mda|mdb|mde|mdt|mdw|mdz|msc|msh|msh1|msh1xml|msh2|msh2xml|mshxml|msi|msp|mst|msu|ops|osd|pcd|pdf|pif|pl|plg|png|ppt|pptx|prf|prg|printerexport|ps1|ps1xml|ps2|ps2xml|psc1|psc2|psd1|psdm1|pst|rar|reg|scf|scr|sct|shb|shs|swf|sys|theme|tmp|url|vb|vbe|vbp|vbs|vsmacros|vsw|webpnp|website|ws|wsc|wsf|wsh|xbap|xll|xls|xlsx|xnk|zip))\b'"

# Remove ANSI color codes from output:
alias nocol='sed -r "s/\x1B\[([0-9]{1,2}(;[0-9]{1,2})?)?[m|K]//g"'

# Run top or htop only showing processes for the current user:
alias topr="top -u $(whoami)"
alias htopr="htop -u $(whoami)"

# Insert commas in numbers (e.g., from logs or numeric outputs) while ignoring date formats:
alias commify="sed -e :a -e 's/\(.*[0-9]\)\([0-9]\{3\}\)/\1,\2/;ta'"

# Convert CSV to pipe-delimited, handling quoted fields properly:
alias csv2pipe="sed -Ee :1 -e 's/^(([^\",]|\"[^\"]*\")*),/\1|/;t1'"

# Whois by Cymru:
alias cwhois="whois -h whois.cymru.com " -v dump AS${1}""

###############################################################################
# 10) SSH ALIASES FOR QUICK REMOTE ACCESS
###############################################################################
alias acme="ssh -i ~/.ssh/luminate.pem AAAAAAAAAAAAAAAAAA@sh1.acme.AAAAAAAAAAAAAAAAAA.com@AAAAAAAAAAAAAAAAAA-prod-aws-us-east-1-acme@AAAAAAAAAAAAAAAAAA-prod-aws-us-east-1-acme.ssh.AAAAAAAAAAAAAAAAAA.luminatesec.com"
acmepush() {
    scp -i ~/.ssh/luminate.pem "${1}" AAAAAAAAAAAAAAAAAA@sh1.acme.AAAAAAAAAAAAAAAAAA.com@AAAAAAAAAAAAAAAAAA-prod-aws-us-east-1-acme@AAAAAAAAAAAAAAAAAA-prod-aws-us-east-1-acme.ssh.AAAAAAAAAAAAAAAAAA.luminatesec.com:/home/AAAAAAAAAAAAAAAAAA
}

alias tonic="ssh -i ~/.ssh/luminate.pem AAAAAAAAAAAAAAAAAA@proxy-tonic-AAAAAAAAAAAAAAAAAA-com@proxy-tonic-AAAAAAAAAAAAAAAAAA-com.ssh.AAAAAAAAAAAAAAAAAA.luminatesec.com"
alias caldera="ssh -i ~/.ssh/luminate.pem LabAdmin@offsec-caldera-01-ssh@offsec-caldera-01-ssh.ssh.AAAAAAAAAAAAAAAAAA.luminatesec.com"
alias kali="ssh -i ~/.ssh/luminate.pem LabAdmin@offsec-kali-01-ssh@offsec-kali-01-ssh.ssh.AAAAAAAAAAAAAAAAAA.luminatesec.com"

###############################################################################
# 11) HELPER FUNCTIONS
###############################################################################
# Convert a total number of seconds into HH:MM:SS format. (No float support.)
# Input can't be floating point numbers.
# "TIMEFORMAT=%R" (elapsed time in seconds) needs to be enabled
# Use - "convertsecs <seconds>"
convertsecs() {
  ((h=${1}/3600))
  ((m=(${1}%3600)/60))
  ((s=${1}%60))
  printf "%02d:%02d:%02d\n" $h $m $s
}

# Convert a large byte count into human-friendly units (B, kB, MB, ...).
# Removes commas first, then does calculations.
bytes2human () {
    awk '
    {
        gsub(/,/, "", $0)     # remove commas
        num = $0 + 0          # ensure numeric

        units = "B kB MB GB TB PB EB ZB YB"
        split(units, unitArray, " ")

        i = 1
        while (num >= 1000 && i < length(unitArray)) {
            num /= 1000
            i++
        }

        printf "%.2f %s\n", num, unitArray[i]
    }'
}

# A universal extraction function based on file extension.
# Example usage: extract file.tar.gz
extract() {
    # Ensure the argument is a *file* before proceeding.
    if [ -f "$1" ] ; then
        case "$1" in

            # ----------------------------------------------------------------------------
            #  Standard tar-based archives (often used on Linux systems)
            # ----------------------------------------------------------------------------
            *.tar.bz2)   # Tar archive compressed with bzip2
                tar xvjf "$1"
                ;;
            *.tar.gz)    # Tar archive compressed with gzip (sometimes .tgz)
                tar xvzf "$1"
                ;;
            *.tar.xz)    # Tar archive compressed with xz
                tar xvJf "$1"
                ;;
            *.tar.lz)    # Tar archive compressed with lzip
                tar --lzip -xvf "$1"
                ;;
            *.tar.lzma)  # Tar archive compressed with lzma
                tar --lzma -xvf "$1"
                ;;
            *.tar.zst)   # Tar archive compressed with zstd
                # unzstd the file, then extract the resulting .tar
                unzstd "$1" && tar xvf "${1%.zst}"
                ;;
            *.tar)       # Uncompressed tar archive
                tar xvf "$1"
                ;;
            *.tbz2)      # Short for .tar.bz2
                tar xvjf "$1"
                ;;
            *.tgz)       # Short for .tar.gz
                tar xvzf "$1"
                ;;

            # ----------------------------------------------------------------------------
            # Single-file compressed formats (non-tar)
            # ----------------------------------------------------------------------------
            *.bz2)       # bzip2 single-file compression
                bunzip2 "$1"
                ;;
            *.gz)        # gzip single-file compression
                gunzip "$1"
                ;;
            *.xz)        # xz single-file compression
                unxz "$1"
                ;;
            *.lz)        # lzip single-file compression
                lzip -d "$1"
                ;;
            *.lzma)      # lzma single-file compression
                unlzma "$1"
                ;;
            *.zst)       # zstd single-file compression
                unzstd "$1"
                ;;
            *.Z)         # "compress" utility (very old format)
                uncompress "$1"
                ;;
            *.gz2)       # Rare/typo double extension for gzip
                gzip -d "$1"
                ;;

            # ----------------------------------------------------------------------------
            # Popular archive formats
            # ----------------------------------------------------------------------------
            *.rar)       # RAR archive
                unrar x "$1"
                ;;
            *.zip)       # ZIP archive
                unzip "$1"
                ;;
            *.7z)        # 7-zip archive
                7z x "$1"
                ;;
            *.swm)       # Split WIM file (Windows imaging)
                7z x "$1"
                ;;
            *.cab)       # Windows Cabinet file
                cabextract "$1"
                ;;
            *.arj)       # ARJ archive (older DOS-era format)
                unarj e "$1"
                ;;
            *.lzh)       # LZH/LHA archive (older Japanese format)
                lha -x "$1"
                ;;
            *.sfx)       # Self-extracting archive (often a 7z or RAR in .exe form)
                7z x "$1"
                ;;
            *.pak)       # Package files (common in games)
                7z x "$1"
                ;;
            *.sit)       # StuffIt archive (common on old Mac OS)
                unar "$1"
                ;;

            # ----------------------------------------------------------------------------
            # Disk images / special container formats
            # ----------------------------------------------------------------------------
            *.dmg)       # macOS disk image (attach/mount)
                hdiutil attach "$1"
                ;;
            *.iso)       # ISO CD/DVD image
                7z x "$1"
                ;;
            *.img)       # Generic disk image (7z can often handle it)
                7z x "$1"
                ;;
            *.vhd)       # Virtual Hard Disk
                7z x "$1"
                ;;
            *.vmdk)      # VMware Virtual Disk
                7z x "$1"
                ;;
            *.ova)       # Open Virtual Appliance (tar-based)
                tar xvf "$1"
                ;;
            *.qemu)      # QEMU disk image
                qemu-img convert "$1" -O raw "${1%.qemu}.img"
                ;;
            *.hfs)       # HFS disk image (old Mac format)
                hfsutils -x "$1"
                ;;
            *.squashfs)  # SquashFS filesystem image
                unsquashfs "$1"
                ;;

            # ----------------------------------------------------------------------------
            # Misc. Windows / macOS / other
            # ----------------------------------------------------------------------------
            *.cpio)      # cpio archive
                cpio -idmv < "$1"
                ;;
            *.deb)       # Debian package (ar archive)
                ar x "$1"
                ;;
            *.rpm)       # RPM package
                rpm2cpio "$1" | cpio -idmv
                ;;
            *.apk)       # Android APK (zip format)
                unzip "$1"
                ;;
            *.jar)       # Java ARchive (zip format)
                unzip "$1"
                ;;
            *.war)       # Java Web Archive (zip format)
                unzip "$1"
                ;;
            *.ear)       # Java Enterprise Archive (zip format)
                unzip "$1"
                ;;
            *.appx)      # Windows App Package (zip format)
                unzip "$1"
                ;;
            *.msi)       # Windows Installer
                msiextract "$1"
                ;;
            *.crx)       # Chrome extension (zip format)
                unzip "$1"
                ;;
            *.cpz)       # Comic Book (page zip)
                7z x "$1"
                ;;
            *.cbr)       # Comic Book RAR
                unrar x "$1"
                ;;
            *.cbz)       # Comic Book ZIP
                unzip "$1"
                ;;
            *.xar)       # XAR (used by .pkg on macOS, etc.)
                xar -xf "$1"
                ;;
            *.esd)       # Windows Electronic Software Download
                7z x "$1"
                ;;
            *.pkg)       # macOS .pkg (xar-based)
                xar -xf "$1"
                ;;
            *.mo)        # GNU Gettext compiled message catalog
                msgunfmt "$1" -o "${1%.mo}.po"
                ;;
            *.dat)       # Generic .dat file; try 7z
                7z x "$1"
                ;;

            # ----------------------------------------------------------------------------
            # Media conversions & other catch-all
            # ----------------------------------------------------------------------------
            *.flv)       # Flash video; convert to .mp4 container with ffmpeg
                ffmpeg -i "$1" -c copy "${1%.flv}.mp4"
                ;;
            *.ldb)       # Often LevelDB or RocksDB files; fallback to 7z extraction
                7z x "$1"
                ;;

            # ----------------------------------------------------------------------------
            # Fallback if the extension is not recognized
            # ----------------------------------------------------------------------------
            *)
                echo "'$1' cannot be extracted via this extract function"
                ;;
        esac
    else
        # If it's not a regular file, print an error
        echo "'$1' is not a file that can be extracted via this extract function"
    fi
}

###############################################################################
# 12) ENVIRONMENT / PATHS
###############################################################################
# Homebrew first (so node/npm come from brew unless asdf overrides on purpose)
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# npm global bin (only if npm exists; avoids startup errors)
if command -v npm >/dev/null 2>&1; then
  NPM_GLOBAL_BIN="$(npm bin -g 2>/dev/null)"
  [ -n "$NPM_GLOBAL_BIN" ] && export PATH="$PATH:$NPM_GLOBAL_BIN"
fi

# TeX & your bins
export PATH="/Applications/TeX:$PATH"
export PATH="$HOME/bin:$PATH"
export PATH="/opt/homebrew/opt/gawk/libexec/gnubin:$PATH"

# asdf shims AFTER brew (so `asdf global nodejs system` works cleanly)
export PATH="$PATH:$HOME/.asdf/shims"

###############################################################################
# 13) "KALI ALT" - ZSH INTERACTIVE OPTIONS, COMPLETIONS, AND PROMPT CONFIG
###############################################################################
# Some Zsh custom options to enhance usability:
setopt autocd              # Change directory by typing its name only
#setopt correct            # Uncomment to auto-correct minor typos
setopt interactivecomments # Allow interactive shell comments (using #)
setopt magicequalsubst     # Expand filenames in 'var=filename' form
setopt nonomatch           # Don't throw errors on unmatched glob patterns
setopt notify              # Immediate notification of background job completion
setopt numericglobsort     # Numeric sorting of file names (e.g., file2 < file10)
setopt promptsubst         # Enable command substitution in the prompt

# Adjust how Zsh treats "word characters" (remove '/' from word chars).
WORDCHARS=${WORDCHARS//\/}

# Hide the extra % at end of line
PROMPT_EOL_MARK=""

# Keybindings (Emacs mode + some special combos):
bindkey -e                                        # Emacs-like key bindings
bindkey ' ' magic-space                           # Expand history on space
bindkey '^U' backward-kill-line                   # Ctrl+U
bindkey '^[[3;5~' kill-word                       # Ctrl+Delete
bindkey '^[[3~' delete-char                       # Delete key
bindkey '^[[1;5C' forward-word                    # Ctrl+Right
bindkey '^[[1;5D' backward-word                   # Ctrl+Left
bindkey '^[[5~' beginning-of-buffer-or-history    # PageUp
bindkey '^[[6~' end-of-buffer-or-history          # PageDown
bindkey '^[[H' beginning-of-line                  # Home
bindkey '^[[F' end-of-line                        # End
bindkey '^[[Z' undo                               # Shift+Tab = undo

# If you want to manually manage compinit, you can uncomment these:
# autoload -Uz compinit
# compinit -d ~/.cache/zcompdump

# Some zstyle completions (menu select, auto-descriptions, etc.)
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' rehash true
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# History configs
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=20000

setopt hist_expire_dups_first # Remove older duplicate commands when exceeding HISTSIZE
setopt hist_ignore_dups       # Avoid storing duplicated commands
setopt hist_ignore_space      # Ignore commands that start with a space
setopt hist_verify            # Show expanded command before running
setopt share_history          # Share command history across sessions
# setopt inc_append_history   # Add new history lines incrementally to $HISTFILE

# Format for 'time' output in Zsh
TIMEFMT=$'\nreal\t%E\nuser\t%U\nsys\t%S\ncpu\t%P'

# Force color prompt, if terminal supports it
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac
force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        color_prompt=yes
    else
        color_prompt=
    fi
fi

###############################################################################
# 14) PROMPT CONFIGURATION FUNCTION
###############################################################################
configure_prompt() {
    # Default symbol (mushroom + alien). If root, show a skull.
    prompt_symbol=" 🍄 👽 "
    [ "$EUID" -eq 0 ] && prompt_symbol=" 💀 "

    case "$PROMPT_ALTERNATIVE" in
        twoline)
            PROMPT=$'%F{%(#.blue.green)}┌──${debian_chroot:+($debian_chroot)─}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))─}(%B%F{%(#.red.blue)}%n'$prompt_symbol$'%m%b%F{%(#.blue.green)})-[%B%F{reset}%(6~.%-1~/…/%4~.%5~)%b%F{%(#.blue.green)}]\n└─%B%(#.%F{red}#.%F{blue}$)%b%F{reset} '
            # Right-side prompt shows exit codes and background jobs
            RPROMPT=$'%(?.. %? %F{red}%B⨯%b%F{reset})%(1j. %j %F{yellow}%B⚙%b%F{reset}.)'
            ;;
        oneline)
            PROMPT=$'${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%B%F{%(#.red.blue)}%n@%m%b%F{reset}:%B%F{%(#.blue.green)}%~%b%F{reset}%(#.#.$) '
            RPROMPT=
            ;;
        backtrack)
            PROMPT=$'${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%B%F{red}%n@%m%b%F{reset}:%B%F{blue}%~%b%F{reset}%(#.#.$) '
            RPROMPT=
            ;;
    esac
    unset prompt_symbol
}

# Variables that define the default prompt style:
# START KALI CONFIG VARIABLES
PROMPT_ALTERNATIVE=twoline
NEWLINE_BEFORE_PROMPT=yes
# STOP KALI CONFIG VARIABLES

# If using a Python venv, disable the default environment prompt:
VIRTUAL_ENV_DISABLE_PROMPT=1

# Actually call our function to configure the prompt now
configure_prompt

# Allow LS_COLORS to help with completions
# LS_COLORS=GxFxCxDxBxegedabagaced
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'

# Enable .dircolors
if [ -r ~/.dircolors ]; then
    eval "$(gdircolors -b ~/.dircolors)"
fi

# If you also have a local zsh-syntax-highlighting file, do custom highlighting:
# (We do it above in # 8, but here is an extra check if it’s needed.)
# if [ -f /Users/rjea/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting ]; then
#   ...
# fi

# This toggles between one-line and two-line prompts via Ctrl+P:
toggle_oneline_prompt(){
    if [ "$PROMPT_ALTERNATIVE" = oneline ]; then
        PROMPT_ALTERNATIVE=twoline
    else
        PROMPT_ALTERNATIVE=oneline
    fi
    configure_prompt
    zle reset-prompt
}
zle -N toggle_oneline_prompt
bindkey ^P toggle_oneline_prompt

# Pre-prompt hook: Print a newline if it’s not the first prompt, etc.
precmd() {
    print -Pnr -- "$TERM_TITLE"
    if [ "$NEWLINE_BEFORE_PROMPT" = yes ]; then
        if [ -z "$_NEW_LINE_BEFORE_PROMPT" ]; then
            _NEW_LINE_BEFORE_PROMPT=1
        else
            print ""
        fi
    fi
}

###############################################################################
# 15) CONDA INITIALIZATION (AUTO-GENERATED)
###############################################################################
# The conda init block is typically placed here automatically:
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
# . "/opt/anaconda3/etc/profile.d/conda.sh"  # commented out by conda initialize
    else
# export PATH="/opt/anaconda3/bin:$PATH"  # commented out by conda initialize
    fi
fi
unset __conda_setup

###############################################################################
# 16) GOOGLE CLOUD SDK INITIALIZATION
###############################################################################
# Update PATH for the Google Cloud SDK
if [ -f '/Users/rjea/Downloads/google-cloud-sdk/path.zsh.inc' ]; then
    . '/Users/rjea/Downloads/google-cloud-sdk/path.zsh.inc'
fi

# If kubectl is installed, load its Zsh completion:
[[ $commands[kubectl] ]] && source <(kubectl completion zsh)

###############################################################################
# 17) ITERM2 SHELL INTEGRATION
###############################################################################
# If using iTerm2 on macOS with shell integration scripts, source them here:
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

###############################################################################
# 18) EXTRA COMPLETION & FPATH
###############################################################################
# Additional zstyle for completions:
zstyle ':completion:*' menu select
fpath+=(~/.zfunc)

###############################################################################
# 19) SNOW CLI COMPLETION
###############################################################################
# If you use the Snow CLI, here's how to enable its completion via Typer:
_snow_completion() {
  eval "$(env _TYPER_COMPLETE_ARGS="${words[1,$CURRENT]}" _SNOW_COMPLETE=complete_zsh snow)"
}
compdef _snow_completion snow

# End of .zshrc

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/rjea/Downloads/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/rjea/Downloads/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/rjea/Downloads/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/rjea/Downloads/google-cloud-sdk/completion.zsh.inc'; fi

# Created by `pipx` on 2025-08-19 16:06:54
export PATH="$PATH:/Users/rjea/.local/bin"

# --- Android SDK (single source of truth) ---
export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"
export ANDROID_HOME="$ANDROID_SDK_ROOT"

if [ -d "$ANDROID_SDK_ROOT/cmdline-tools/latest/bin" ]; then
  PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$PATH"
fi

if [ -d "$ANDROID_SDK_ROOT/platform-tools" ]; then
  PATH="$ANDROID_SDK_ROOT/platform-tools:$PATH"
fi

if [ -d "$ANDROID_SDK_ROOT/emulator" ]; then
  PATH="$ANDROID_SDK_ROOT/emulator:$PATH"
fi

if [ -d "$ANDROID_SDK_ROOT/build-tools" ]; then
  BT_AAPT2_DIR="$(find "$ANDROID_SDK_ROOT/build-tools" -type f -name aapt2 -print -quit 2>/dev/null | xargs dirname 2>/dev/null)"
  BT_APKSG_DIR="$(find "$ANDROID_SDK_ROOT/build-tools" -type f -name apksigner -print -quit 2>/dev/null | xargs dirname 2>/dev/null)"

  if [ -n "$BT_AAPT2_DIR" ] && [ "$BT_AAPT2_DIR" = "$BT_APKSG_DIR" ]; then
    PATH="$BT_AAPT2_DIR:$PATH"
  else
    [ -n "$BT_AAPT2_DIR" ] && PATH="$BT_AAPT2_DIR:$PATH"
    [ -n "$BT_APKSG_DIR" ] && PATH="$BT_APKSG_DIR:$PATH"
  fi
fi

export PATH
# --- end Android SDK ---

# Source Rust environment (if installed)
[ -f "$HOME/.cargo/env" ] &&
. "$HOME/.cargo/env"