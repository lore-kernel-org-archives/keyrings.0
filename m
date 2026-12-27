Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405528;
	b=B/MG/C574xj5vR19WneWOjIKS6cPEW164Gu6ENgTIhRFYO7IDZYcXq9Xk+lWcV4j4YC8
	 PjlptC8JW9Yp61jJLYDHjAUvCIJzA32/pKjCW8g3G0M0WcgoE7ISs9yGlTNUp8gwaj+b2
	 4YQKUIO89oTIUc7Ss61j+DpTsFINGLnnUs0TUc4DK3/QzMgu+tzGpj9zseF9/FBDENM0P
	 rcjN9duyulsFE39UxuClOz5UXfCs+MuxgjI1i1fF/RDWAawHtjTx+ygD4q9j5ckcw5yzx
	 QBceePPfCxB6rzRcDYlJtRqmCCi8HcXH52nt3PmxzV/DxkF8vM62u/YF12Bx3JA8dJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405528;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LVXPAQzOMXyfxTDPmv1xWj4mXBmpxZKKaVxMaK+FxO0=;
	b=JnShlGwKigtJ9OAPoKA4eJZcRkU5Q9CA61YFjWQCvE0hzy/5EUnGAol9+zAwef9jMPrY
	 p17NFoONsv2J3Kj79Pf2Jr2JSYqh9zW1m38NleAWYnWZSiuT8caALI2wWWbn17i4q7Kj1
	 +XWRXKYxSIO3RHAmL1sK9M2ldlGMOHptEJeiAXscLmeI62LHaqZrdl5Uo2doVujh8oD5e
	 F5uOTKe6WYi8MmbN+7+B+e6+20QcaORNz21Mj7wcsrZhb7oGQmMONpAvT5n0qjOpUMAPo
	 dc9sVCE43r8n6QERIrHFfnVlqDmm73DCzomHaduKl67yudtwrSceBWs9hpB4QSZo1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ED7606A31F
	for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 21:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3ED7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-721201be263so2197955eaf.3
        for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 13:05:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405527; x=1799010327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVXPAQzOMXyfxTDPmv1xWj4mXBmpxZKKaVxMaK+FxO0=;
        b=eYNR+/0ufoK2TEbnHnSYQ57aYRxw8nTRPKW43+rQcuUAfLj5mkvVxgW2CS888Kw3Gp
         eSORCri22vzMdw9HHCW/sXGNSp4a3CiGNlJ6D0S/sf8+xbFZoMcimqn9XW9RSWDlvEcr
         A+CvbxLuxBQM7p8FuPZ1ovhPve8+2WP5cWcpummK0TMGCqqp1KljwdDPPgSZOfaueMhu
         MS1cc0eSIycys+wguXe1wFNxL3liiiiNlirlCIxPkEThixzltZ9nvb6MHtnMthD7TxLO
         BvDUMdUUCfXE4GuhEIn9XGsS++BC/L5xHMpObcW9UmBqhHSE9VaqPej1PXtfbTLIXhiG
         LcCQ==
X-Forwarded-Encrypted: i=1; AL+hErHfGTn5F/PbRy593MDeFeNJ7xFanmg7rq5ED5JFg3NTBqIGdludqWbij7qUtooIzKEWSyYif0GPbw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHP+UzA3uQk7Z9kqxan9WcTcFtQSIUbNEvAsKekJfrH1eJODYrA
	UZ5jXrqIcjD1aQPElFlCJ4JR20x6BTGek0jCfcL78z6yfTxGVR9k7noHEWZuySFWXTw=
X-Gm-Gg: AZFdTZesQvmBvO/k+Sung8vnah4S/C+NQJlGqKFzA3iyjK6Vfp6D1zj95SaLNApQlMb
	D+sTr0UuPy28sVrh5MnxlA3F/eQd+R0bOmcaB8UlJrtgjOnQnp2YDjXmbEZrh/3KI2ujqzCG0ky
	yJJfD7yROp9/GuJFQBu324Q5qFmtwnnKyf0Pwhe2MRFmoOYJEDT8clgieegXHX1zPVHHbPhr420
	kYmd2PFq116sNpdGC2wQfvcSAN7EBDaVPhZIkeaK4EiNt+nxRIfqdB1G+1F4eVgZrfz2tuEbG6F
	NI2ZYm21Fqw8UVVYGMgkfwBGohd1mYnUQvMq9FD9Y+Fr8zm+1uyPaOcNxVLPep6E6rkktwHA5bN
	ouQgn2tBqq8PJgkMTBVuEDSC2dqYA6DeMSdRVvt1+CpZT08T91cHR2C/OwlbBPL0f+EHakTgdKS
	XdryzsUQa0tKxL/af/GUt0pJCzrzksdm57GPDJHKMGE9Lc4IzqbNHH8EjdTzCOBrF+Bp65dvNp+
	FQoR4irXGw1+8UbsYVyqtu6tkHq3WqxlSaOU8U0KeWl94dSeu0Cume1JlcOt6HTt5pcAdM3oR6Y
	Hu5dLiJ+cVqGSExaC3xogavZEvJFhrRjx63YyYiK1PoI2fEWhaBbYrf/QApqvc2HHBnXn0cwKHf
	I46sR5OpMr6IC+ggbt/ps4xz0U0Y=
X-Received: by 2002:a05:6820:4d0b:b0:72f:5928:e306 with SMTP id 006d021491bc7-73ac3c219c6mr12618740eaf.21.1798405526804;
        Sun, 27 Dec 2026 13:05:26 -0800 (PST)
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com. [209.85.161.49])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm19987246eaf.4.2026.12.27.13.05.26
        for <keyrings@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:05:26 -0800 (PST)
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7206decfbc3so2746581eaf.2
        for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 13:05:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4GOIPDla95hN9DrSuzSUgO7G2zscj61KgI+Xo+Kmt8yTusEblV68tQLTv39YHg0YXFkGGNgA+ng==@vger.kernel.org
X-Received: by 2002:a05:6820:2a3:b0:700:52ae:7e4a with SMTP id
 006d021491bc7-73ac696223cmr9914941eaf.71.1798405526399; Sun, 27 Dec 2026
 13:05:26 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798270512.git.lukas@wunner.de> <8efea256fb8e9af0484b7e524fd2800d7f490e80.1798270512.git.lukas@wunner.de>
In-Reply-To: <8efea256fb8e9af0484b7e524fd2800d7f490e80.1798270512.git.lukas@wunner.de>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:05:15 +0000
X-Gmail-Original-Message-ID: <CAOs+rJVFLNx-CzXQuCxkAmM_oF5nKwfqk4KniDbL1Y5wqa7bCA@mail.gmail.com>
X-Gm-Features: Aa3M54qPGotxkMchdWJ6xPs6UdAiLN_QL59fGPfDvD7de2Wg1uluf-cWT2mn-Cw
Message-ID: <CAOs+rJVFLNx-CzXQuCxkAmM_oF5nKwfqk4KniDbL1Y5wqa7bCA@mail.gmail.com>
Subject: Re: [PATCH 1/2] X.509: Support Subject Key Identifier larger than 127 bytes
To: Lukas Wunner <lukas@wunner.de>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org, 
	linux-crypto@vger.kernel.org, Orjan Albriktsen <orjan.albriktsen@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:39=E2=80=AFAM Lukas Wunner <lukas@wunner.de> wro=
te:
>
> =C3=98rjan reports that an X.509 certificate provided by the UEFI firmwar=
e on
> a Lenovo Yoga Pro 7 14IMH9 cannot be parsed by x509_process_extension()
> because the function incorrectly assumes that the Subject Key Identifier
> never exceeds 127 bytes:  Larger sizes are encoded in ASN.1 "long form",
> which the function does not support.
>
> Overcome this limitation by introducing an asn1_decode_length() helper
> supporting both "short form" and "long form" length encoding and use it
> in x509_process_extension() to determine the length of the Subject Key
> Identifier.
>
> Reported-by: =C3=98rjan K. Albriktsen <orjan.albriktsen@gmail.com>
> Tested-by: =C3=98rjan K. Albriktsen <orjan.albriktsen@gmail.com>
> Closes: https://lore.kernel.org/r/CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmr=
hYEc0Rc3ciPg@mail.gmail.com/
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---
>  crypto/asymmetric_keys/x509_cert_parser.c | 14 ++++++----
>  include/linux/asn1_decoder.h              |  3 +++
>  lib/asn1_decoder.c                        | 45 +++++++++++++++++++++++++=
++++++
>  3 files changed, 57 insertions(+), 5 deletions(-)
>
> diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetri=
c_keys/x509_cert_parser.c
> index bfd10f0..c14fbbf 100644
> --- a/crypto/asymmetric_keys/x509_cert_parser.c
> +++ b/crypto/asymmetric_keys/x509_cert_parser.c
> @@ -574,6 +574,7 @@ int x509_process_extension(void *context, size_t hdrl=
en,
>         struct x509_parse_context *ctx =3D context;
>         struct asymmetric_key_id *kid;
>         const unsigned char *v =3D value;
> +       size_t llen, _vlen;
>
>         pr_debug("Extension: %u\n", ctx->last_oid);
>
> @@ -581,14 +582,17 @@ int x509_process_extension(void *context, size_t hd=
rlen,
>                 /* Get hold of the key fingerprint */
>                 if (ctx->cert->skid || vlen < 3)
>                         return -EBADMSG;
> -               if (v[0] !=3D ASN1_OTS || v[1] !=3D vlen - 2)
> +               if (v[0] !=3D ASN1_OTS)
>                         return -EBADMSG;
> -               v +=3D 2;
> -               vlen -=3D 2;
> +               if (asn1_decode_length(v, vlen, &llen, &_vlen))

Given that we declared asn1_decode_length() returning proper error
code, how about capturing the return code as ret here and returning
ret, if non-zero (in case it will return other error codes in the
future)?

> +                       return -EBADMSG;
> +               if (vlen !=3D 1 + llen + _vlen)
> +                       return -EBADMSG;
> +               v +=3D 1 + llen;
>
> -               ctx->cert->raw_skid_size =3D vlen;
> +               ctx->cert->raw_skid_size =3D _vlen;
>                 ctx->cert->raw_skid =3D v;
> -               kid =3D asymmetric_key_generate_id(v, vlen, "", 0);
> +               kid =3D asymmetric_key_generate_id(v, _vlen, "", 0);
>                 if (IS_ERR(kid))
>                         return PTR_ERR(kid);
>                 ctx->cert->skid =3D kid;
> diff --git a/include/linux/asn1_decoder.h b/include/linux/asn1_decoder.h
> index b41bce8..e69934f 100644
> --- a/include/linux/asn1_decoder.h
> +++ b/include/linux/asn1_decoder.h
> @@ -18,4 +18,7 @@ extern int asn1_ber_decoder(const struct asn1_decoder *=
decoder,
>                             const unsigned char *data,
>                             size_t datalen);
>
> +int asn1_decode_length(const unsigned char *data, size_t datalen, size_t=
 *llen,
> +                      size_t *vlen);
> +
>  #endif /* _LINUX_ASN1_DECODER_H */
> diff --git a/lib/asn1_decoder.c b/lib/asn1_decoder.c
> index 5738ae2..451eb5a7 100644
> --- a/lib/asn1_decoder.c
> +++ b/lib/asn1_decoder.c
> @@ -518,5 +518,50 @@ int asn1_ber_decoder(const struct asn1_decoder *deco=
der,
>  }
>  EXPORT_SYMBOL_GPL(asn1_ber_decoder);
>
> +/**
> + * asn1_decode_length - Decode length of an ASN.1 TLV triplet
> + * @data: Pointer to the TLV triplet
> + * @datalen: Length of @data buffer
> + * @llen: Returns the length of the TLV's Length component
> + * @vlen: Returns the length of the TLV's Value component
> + *
> + * Decode the length of an ASN.1 Type/Length/Value triplet and return it=
 in
> + * @llen and @vlen.  Supports short and long form encoding, but not inde=
finite
> + * length encoding for simplicity.  Supports only a @vlen up to 4 GBytes=
.
> + * Caller must ensure that @datalen is >=3D 2.  Caller is responsible fo=
r
> + * checking that @datalen equals or exceeds the returned length of the
> + * TLV triplet, which is 1 + @llen + @vlen.
> + *
> + * Return 0 on success or -EBADMSG on indefinite length encoding, insuff=
icient
> + * @datalen or overflow.
> + */
> +int asn1_decode_length(const unsigned char *data, size_t datalen, size_t=
 *llen,
> +                      size_t *vlen)
> +{
> +       __be32 longform =3D 0;
> +
> +       if (data[1] < ASN1_INDEFINITE_LENGTH) {
> +               *vlen =3D data[1];
> +               *llen =3D 1;
> +               return 0;
> +       }
> +
> +       if (data[1] =3D=3D ASN1_INDEFINITE_LENGTH)
> +               return -EBADMSG; /* unsupported for now */
> +
> +       *llen =3D data[1] & ~ASN1_INDEFINITE_LENGTH;
> +       if (*llen + 2 > datalen)
> +               return -EBADMSG;
> +       if (*llen > sizeof(longform))
> +               return -EBADMSG;
> +
> +       memcpy((u8 *)&longform + sizeof(longform) - *llen, data + 2, *lle=
n);
> +       *vlen =3D be32_to_cpu(longform);
> +       *llen +=3D 1;
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(asn1_decode_length);
> +
>  MODULE_DESCRIPTION("Decoder for ASN.1 BER/DER/CER encoded bytestream");
>  MODULE_LICENSE("GPL");
> --
> 2.53.0
>

Ignat
