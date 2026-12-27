Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405897;
	b=4aA7M4oCpQLdLRfegiG16SAn0QcTor4ligMagYrCnzF228ikwVhOqZbw5/ctoTb+yBRz
	 ckHRe+O0dHM/rYSFik6gEZ5YU21cApLCOxmqleppYOg+jdVsnk2ZH0kRFTsk2Mgy0EXed
	 bC6/NIQvUviFUpgzuenpI3g/ulzrdbNWIB7l6/0KDEoDicniOuVur8Q2eKMy0/g1oF0Nj
	 O71ySSNnk3+muyUX4u+I8o+V5UmvbOFCORwwlZtRQfhYYo0lxky7gNAwh1fKRycDqxkPb
	 f3gRoiDOe10RixyNRUqC+Y6Z+XkpmL72Y1NDigSuqz1lEHqXEM/koOYLuNp31m7dLew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405897;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dR3AMuqicUROY2YZAw5JjktjmC34zDpzQrWXXh8WApo=;
	b=5bOhsNJ8dty/Sa4vfAdtoDc5kYIsq46MakryyIdCfppRGEmqVnFOeDrVW9r3ly+hzaey
	 5x/o23qKom7vwdCG7X2QwYVWuNCK1vnPBd3BFnCQT/RRh+wSK0iOD2AiVo+rmRlZmY6GH
	 +3H9MLU12MV84/IJPyFwiOzhGeZkZsmjULjkGQjJiLxS2m4RqFM9GinRlgH9pKE1Crs+2
	 mn5m1PGYAjdVWrWQ3Rh8U32ADxr1G9XBtn1IMJd21sEGTnQwAUp6bmMh/+BOGOIIzExvz
	 BFUt8QaufUs9UZsSCu5+Qh5XRpaqcNacm1fO15GR+6+PkaK54vkKpVu6D6hfnenXTrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5F4606A31F
	for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 21:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86667bee4d4so2736918a34.2
        for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 13:11:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405895; x=1799010695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dR3AMuqicUROY2YZAw5JjktjmC34zDpzQrWXXh8WApo=;
        b=o9yE3D2ULcjnue+wI1FTUjF53IKkzTDgn+tq/WxIRKQ0+28lz8Ox+WVJq7Y/47eDBc
         PyG9r5wW0XEHbjLeW6bIzE8KtPFIbaGVOQutEJHSLXT8vwn2fWCUqJyVYuRySS9vBqCV
         WrtDUsfbcFBQCqYCHkS1kw9/0uDgQ963e9LbG5Zxw4s1nDIOSl4ttZ+e/cioo5FGWMIq
         dnAEnR6jzWBnowOQGOJNoF5/NK+stLku/DveeDvJt2UOBzVJycr/YFDQY9lrjuHw85pD
         VzYgEwjlPnjztNf4N+6jiZlqujKJvblWYavv4OSsU5x2kr+fzSZWG1r6sjZwBwRZVlGr
         Y9xg==
X-Forwarded-Encrypted: i=1; AL+hErG6hsyV6c7eDSfCJf0qXY0t8DgmPOG3GzcweBZzf3mvq3a6LEdDrZX6QOZ8CaOZZi/XvqSdwF3YYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXdmwaewfjgs4h4IOwPRHwlQABP9Z5DCrG5ji2ulEMezUIhw1G
	mkn3GcicKSaoE03hLuBrixF7bRQS0K2BzIbxVr9ZKx2zAMc3uRMW6wTfyJ94Za+JpZiE7A==
X-Gm-Gg: AZFdTZekWHO4Cd0FeUB21HUP1wB+xLerTM3/99iIuaNdOagUU3l7PCGQjV3UqqDud3k
	SohIMAbRRCUnxCXVhu2RWbCPMCnOEG7F8EBMLBZbBbIH9ysjB0NAYzBwTUqO/dYM6WlhBXPzODM
	mAJ3MD1YMbqidR/xZBNgUHWlj0nlVyvz0fbA2CO5e+z/KXqJaxHwypoWgbwC9epVp+cFcQ5VrZM
	xn/weYaHDrTnD4+z76sSfbwQdbBIUmVWymhbk2lOHP1I5A8Ny6JggLZzOIEDfgjK/RMY2TC9/cu
	Sufwrorwa1Zx5FnWTWUCG1s4BD8RWGi1fZBop5ieO1OAesijHg65dhQhTw6CEByORVYLlGxrLah
	3cMAmXts/cFO7aOJySkOHnVPoKobET5oiQ4DXaaVGtHK4kA/Rgxdy3exoXdRTS5uwKYkTaMwLdM
	VkUps3AlXvD6fgw792JvQG7pGYybYPsFelRk0cmwqCwkDi8hFbGybDtIjalCUzECUoXEXXadk6T
	5ajeuvwnFyomTxBGhhvUxVjEeToKmOw1/lpCaIM0XbhlbJTi8YRg1gs0Y/8zJL8VB8HltEQPPq1
	OqwkY6gDmsIwFWCSY+/MQ75fhMxfV2J8POX/y6tpC8cphV3SYmaXrqgnsNSiQ8W9Ia1FqMxUbfs
	FFICldg==
X-Received: by 2002:a05:6809:182:20b0:58b:f94e:7cbc with SMTP id 5614622812f47-58bf94e7ecfmr7501640b6e.24.1798405895494;
        Sun, 27 Dec 2026 13:11:35 -0800 (PST)
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com. [209.85.161.46])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm18784216b6e.8.2026.12.27.13.11.35
        for <keyrings@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:11:35 -0800 (PST)
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7255d0d41ccso2461789eaf.0
        for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 13:11:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5WPtsoDtVnpTKG/5xfjZVV3gC3OeytssRDOuvkctWMHM+kXmSJmRkiqGqvak4aeU30JpM66x5YQ==@vger.kernel.org
X-Received: by 2002:a05:6820:2d49:b0:725:4b0f:bbee with SMTP id
 006d021491bc7-73ac59031f8mr12464036eaf.48.1798405894922; Sun, 27 Dec 2026
 13:11:34 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798270512.git.lukas@wunner.de> <4285cf28ebd2a5c9821f41c32116993b81f3cdf7.1798270512.git.lukas@wunner.de>
In-Reply-To: <4285cf28ebd2a5c9821f41c32116993b81f3cdf7.1798270512.git.lukas@wunner.de>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:11:23 +0000
X-Gmail-Original-Message-ID: <CAOs+rJUgJWU8O4xNJUDpxHsTCmB8utseFTwOBPz5mT_jH_W8hw@mail.gmail.com>
X-Gm-Features: Aa3M54o5SYskyeSEtfJJ5G6BJz5o9643xCnihkKSKe68sckLipNYlqA3pbM78Uc
Message-ID: <CAOs+rJUgJWU8O4xNJUDpxHsTCmB8utseFTwOBPz5mT_jH_W8hw@mail.gmail.com>
Subject: Re: [PATCH 2/2] X.509: Support loading certificates larger than 65535 bytes
To: Lukas Wunner <lukas@wunner.de>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org, 
	linux-crypto@vger.kernel.org, Orjan Albriktsen <orjan.albriktsen@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:41=E2=80=AFAM Lukas Wunner <lukas@wunner.de> wro=
te:
>
> x509_load_certificate_list() assumes that certificates never exceed
> 65535 bytes.  That limit can be breached by quantum-resistant algorithms
> because of their huge signatures.
>
> Support larger certificates by migrating to the new asn1_decode_length()
> helper.
>
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---
>  crypto/asymmetric_keys/x509_loader.c | 15 +++++++--------
>  1 file changed, 7 insertions(+), 8 deletions(-)
>
> diff --git a/crypto/asymmetric_keys/x509_loader.c b/crypto/asymmetric_key=
s/x509_loader.c
> index 373b510..9d75025 100644
> --- a/crypto/asymmetric_keys/x509_loader.c
> +++ b/crypto/asymmetric_keys/x509_loader.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-or-later
>
> +#include <linux/asn1_decoder.h>
>  #include <linux/kernel.h>
>  #include <linux/key.h>
>  #include <keys/asymmetric-type.h>
> @@ -8,23 +9,21 @@ int x509_load_certificate_list(const u8 cert_list[],
>                                const unsigned long list_size,
>                                const struct key *keyring)
>  {
> +       size_t plen, llen, vlen;
>         key_ref_t key;
>         const u8 *p, *end;
> -       size_t plen;
>
>         p =3D cert_list;
>         end =3D p + list_size;
>         while (p < end) {
> -               /* Each cert begins with an ASN.1 SEQUENCE tag and must b=
e more
> -                * than 256 bytes in size.
> -                */
> +               /* Each cert begins with an ASN.1 SEQUENCE tag */
>                 if (end - p < 4)
>                         goto dodgy_cert;
> -               if (p[0] !=3D 0x30 ||
> -                   p[1] !=3D 0x82)
> +               if (p[0] !=3D 0x30)
>                         goto dodgy_cert;
> -               plen =3D (p[2] << 8) | p[3];
> -               plen +=3D 4;
> +               if (asn1_decode_length(p, end - p, &llen, &vlen))
> +                       goto dodgy_cert;
> +               plen =3D 1 + llen + vlen;
>                 if (plen > end - p)

My AI agrees with sashiko that a header "30 84 ff ff ff fa" would
cause an overflow on 32-bit systems, pass the check and create an
infinite loop.

>                         goto dodgy_cert;
>
> --
> 2.53.0
>

Ignat
