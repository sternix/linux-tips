#!/bin/sh

# wget -m ile bir siteyi mirrorladığımızda
# uzantı php fakat içerik html oluyor, okumak için html'e çevirmek gerekiyor
# mevcut dizinde aynı adda php ve html dosyalar varsa yedekliyor

FILES=$(ls *.html)
for f in $FILES; do
	# dosya adı uzantısız olarak alınıyor
    BASENAME=$(basename $f .php)
    # eğer aynı adda bir html varsa html.orj olarak yedekle
    if [ -e "$BASENAME.html" ]; then
        mv "$BASENAME.html" "$BASENAME.html.orj"
    fi

    # tümünü html'e çevir
    mv "$BASENAME.php" "$BASENAME.html"
done


