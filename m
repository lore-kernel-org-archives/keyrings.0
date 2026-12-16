Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413509;
	b=TY7aJUuO6j6EB8VSaB7N9YB2WKqsVQW1rc02G/5kx8O3yBCgzxryxTXjfx8FN54vVZUp
	 JC5OEvtbsp8adUUCFjOPQXPJ0JFtUju764cjNL+T/T3hl9tIz/sjvxvqWkxW+KbDGto5N
	 /Zr7Y2vd58JlNkA7EyNjFzw+pOfkHSqPje8gfiKIYeNbiKRWUwz2r722T3/nZ/NTYaRCy
	 uzi5zRxHyx54AO1nY77dXeFrOFONs4CU6+ZIhaBfw+z6UuzgLB6yW4xo1ePLQJ2di2+gd
	 RcGbyWrFSMsmH0fldPMWbV2/gKSsz0eMlmPDl1kxxFxR4sastFRc6aFpHejFMvj+58A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
	b=i+2wLm82LIF2zm9LiY2tFsrFe7w5yeRP0/sP9UErCNa+6MfxViDa0Xiy7oB9vOu7YJuq
	 nNvVVkxZFaRqNSdRpPaSQAc+IZcO7Z1NQgtZ2Y0mPpi1X1LXNGyscZ5gwhl9rNXKd4+ni
	 xCE7j+a8JLwgIVVQNxP+eCfoX0I+puc/Tacr9DdFr/+1EJp9aACBuEtpiy5fT0pZWdrwu
	 8EACLHDk1v+99XHTLXlAg/VFX2QltGVMzCSg73y2V9cYh4FZ2UMnQkrNUDwP71LP26p5i
	 4Lo0/0gWO+DLOyvgn7z1BM08CFZq3Iitqwix/k/jYJI2EuilH+sDSNYV38MJ0EplUtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoPywPFg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEB2606A320
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 09:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEB2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoPywPFg
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc013095d4so587758137.2
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 01:31:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413508; cv=none;
        d=google.com; s=arc-20260327;
        b=BnCD/JMOEwy5SwlZsC3V9sYxVE7UTgl91kN3t3HfRwSGbqPJrB1n6NU6F1hanViSV3
         ZSgazd3VE4DJCiqygFjEFSXSg23a43h0VYkUifMtPtV0SlmmjfwTp4M7gSFlW3Lv34Zx
         fs3GRasCWSTKZ0CeUsa324dt3c72ZL+M9cHScq4sadO76kHl2/VPLhu9x1RIB9w1eijt
         7/A9XlDEmSaRFTd31eGkZA3MsoCJU6uO0zFbwCrOEGh7iqsq6xtsOVBNSKNkiqyNc0Wf
         zAjBRuXDvpK3DCPwUHjJ/UhuN6KnLzys3l7LHNX9q6eFxrpRFN8zfNEMltcvFS3qTXhx
         ypog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
        fh=CQd7Z8Zvq4lHuVvwOcZcZtSLg7aFBTmk/FmS7rBep/E=;
        b=ltzZMGBZ+nXILd9VbfmxkMdK49Wcyllcwup5PfxJ8zm5l1cvGA6yfxSoR1AWhSHqUd
         D9xnxCWRqMskcotXl6v/rQTZJUkB7w/ym/9lygy3Gsi9vGEUi6v6m7ycQFtTDYP6R5kU
         59Qllew5lv8d6Bn3/akk/jXMIJpBbVcR+Wy0W6hRQu7FqJZg3b/C2Xr8k3C8UmMAieLK
         xDrOYf6WCtTLBvqhs5Ezm5RiAxoPty+ezjW+1QUgLTKaD4akSJjXw6GhdcHw4BntaXB6
         I2pQfp4OAWOYGc4COcjrKXPIrXPXMHLZTvy4steQm2rll9s8h8IKZZzpV9xsiAsCF5Sp
         r86A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413508; x=1798018308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
        b=zoPywPFgBoGABf5yRITK6oq4e68FVB+pHRkXtvQqZ77vHQvr3cuQn/WHj5Fjjmzi4J
         YDjSpG84+H9nc97BYeV705kAouAO5sCWcmUXN+Yf+J0k9NcUTcAA3uarfS3fkllQyygp
         98D2d86mGGp9MXskfDHxyBmFlg5Qse0NwZmftbDsfIGoZDGHLTIxoql/wk8CjLuc5TBs
         CaGDjGbOTnzgk26WeoyNT5Q8LRGX+iqOfJQUIUoz0HBhntPN1X5zIrb8NM8sU/AMHIHp
         IY/49CJNO0oR3zS3qFsJ8wi94GL4wAyanAJ4iIWFbovswsUj19kjIS2+WSr74vGgXdhe
         4YEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413508; x=1798018308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxMAUG0BUQkHV/2PQgoeI0QjU4EJjFYajb2A2oBZKQI=;
        b=MECtyaQDUJIWbHcAaT98KtNydtS1GtyzcaIoJTWuNd1MkwVxeu0kIf/qPLK4TlGtIQ
         4UDRCodNZG5TEnSIQ7LCwiCMtCAkZihuorRkD35S85DM0PhSYxU8bZwMSaE3C2YQvBKn
         jPsDTpFOxbI+9t9wcbBcFAhcDOlUSHT2gkHw13gSSxKmp+Hz1khoCE9twLdVKphcRjFT
         mNqbSA5NK7n/dMNUbqRHyMKgsproJG/vqpknIOuoozxyffnog3lv9Nd7Kz29nR4XOgre
         qezMC3Dr3PQY8symZseHgogweDOuf/miAo4r61XGSybL3ZsEIc/Loy7eSUmvR9m/K8/U
         YgPQ==
X-Gm-Message-State: AB4q+uFN1HjL5HT2snAZYLMzPYuwMJCVPAlqKwhpmM1qxg+RwdOIpLYU
	UHeFa3hFZ+6ifELXIZEIuSGWmVujEbQbiG2QWIK3M2xUUYUWNddf6LFDv2boaquYxNa2WCvkB/S
	6P22oXQgnGPiYAOfo10ypFk+UEZmtq/E=
X-Gm-Gg: AZFdTZcz09g7tpAZPE9PJRqGIh6J0+3LtjjIE/jeggUVULKlYwh/8KpbgBJTOm0oDCn
	QpvC3KMrfBvTusp1PnZeqKe31QXAWGkV/TiumNCyttZfmhoLZ/miSOBWJaPLIu4k2saTs++lq1d
	T7SoPXqVHvxDdRuNOUlzE8gr7LAkbodJoxrD6JXUeIPbaMAHZHulU47DWJQ0+IkCi/byiGOA8xg
	fCvyHmM5xRMR79wU4XPy3JU/QXkyWTYHb+kRt8hENCnlf2bhdtC3JuMEfS6y34gz5OTBHmw+y+x
	PMs+XRXGZ7zf+EH3l6lUY9GA9YdkvXGH8hPNKagu8eGR9fDlkujTug7kUp1FTRszkeFRSukpkeI
	YYT4vAiHe+a32xZNSm1hP8ofd//6/hYQ2yYI3JE4OUz9Pe/kaRogZE3gJSoMiO4ODImg/juz/0Q
	E5zbBRRZ/vYsdYr0TDpF+KRUM1I+eIxq/to0uRJ+8WGzCyCLayONuB+mozR1bUkZujronjgOaBD
	FA=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7dbd2521ca5mr562551137.10.1797413508064; Wed, 16 Dec 2026
 01:31:48 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmrhYEc0Rc3ciPg@mail.gmail.com>
 <ayEVwgQM3XPN3Sjg@wunner.de>
In-Reply-To: <ayEVwgQM3XPN3Sjg@wunner.de>
From: =?UTF-8?Q?=C3=98rjan_K=2E_Albriktsen?= <orjan.albriktsen@gmail.com>
Date: Wed, 16 Dec 2026 10:31:37 +0100
X-Gm-Features: Aa3M54qrtezOqCAUFb4YLFcNuZTLFxkIGv79zZMzjzgY8O39X-hLiIwNVbRAHg4
Message-ID: <CABz-JeGvsrr6Xc8jopGY7Y9SZMxOLCyEGV8_4em0fY=_BHt6DA@mail.gmail.com>
Subject: Re: [BUG] X.509: Subject Key Identifier parsing assumes short-form
 DER length
To: Lukas Wunner <lukas@wunner.de>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	dhowells@redhat.com, ignat@linux.win
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lukas,

Thank you very much for investigating the report and preparing a patch.

I would be happy to test it against the original Lenovo Certificate_N9.

Before testing, I noticed the following line in asn1_decode_length():

    memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);

Since longform is a u32, would the pointer arithmetic here operate in
units of sizeof(u32) rather than bytes?

I wanted to clarify this before proceeding with an isolated kernel test.

I will keep you informed of the test results.

Thank you again for your time and assistance.

Kind regards,
=C3=98rjan K. Albriktsen

tir. 15. des. 2026 kl. 11:26 skrev Lukas Wunner <lukas@wunner.de>:
>
> On Tue, Dec 08, 2026 at 08:11:40PM +0100, =C3=98rjan K. Albriktsen wrote:
> > On a Lenovo Yoga Pro 7 14IMH9 (83E2), running Fedora Kinoite 45 with
> > kernel 7.3.8-300.fc45.x86_64, the following messages appear during
> > boot:
> >
> > integrity: Loading X.509 certificate: UEFI:db
> > integrity: Problem loading X.509 certificate -74
>
> Thanks for the report.  Does the patch below resolve the issue?
>
> -- >8 --
>
> From: Lukas Wunner <lukas@wunner.de>
> Subject: [PATCH] X.509: Support Subject Key Identifier longer than 127 by=
tes
>
> =C3=98rjan reports that an X.509 certificate provided by the UEFI firmwar=
e on
> a Lenovo Yoga Pro 7 14IMH9 cannot be parsed by x509_process_extension()
> because it incorrectly assumes that the Subject Key Identifier never
> exceeds 127 bytes.  Larger sizes are encoded in ASN.1 "long form", which
> the function does not support.
>
> Overcome this limitation by introducing an asn1_decode_length() helper
> supporting both "short form" and "long form" length encoding and use it
> in x509_process_extension() to determine the length of the Subject Key
> Identifier.
>
> Reported-by: "=C3=98rjan K. Albriktsen" <orjan.albriktsen@gmail.com>
> Closes: https://lore.kernel.org/r/CABz-JeFfmjWqqdRMTc3wXFUYyqWh-A8VqzEAmr=
hYEc0Rc3ciPg@mail.gmail.com/
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---
>  crypto/asymmetric_keys/x509_cert_parser.c | 14 +++++---
>  include/linux/asn1_decoder.h              |  3 ++
>  lib/asn1_decoder.c                        | 39 +++++++++++++++++++++++
>  3 files changed, 51 insertions(+), 5 deletions(-)
>
> diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetri=
c_keys/x509_cert_parser.c
> index bfd10f0195e0..c14fbbffb4a4 100644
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
> index b41bce82a191..e69934fb4cb1 100644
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
> index 5738ae286b41..530956994109 100644
> --- a/lib/asn1_decoder.c
> +++ b/lib/asn1_decoder.c
> @@ -518,5 +518,44 @@ int asn1_ber_decoder(const struct asn1_decoder *deco=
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
> + * Caller must ensure that @datalen is >=3D 2.
> + *
> + * Return 0 on success or -EBADMSG on insufficient @datalen or overflow.
> + */
> +int asn1_decode_length(const unsigned char *data, size_t datalen, size_t=
 *llen,
> +                      size_t *vlen)
> +{
> +       u32 longform =3D 0;
> +
> +       if (data[1] < 128) {
> +               *vlen =3D data[1];
> +               *llen =3D 1;
> +               return 0;
> +       }
> +
> +       *llen =3D data[1] & 0x7f;
> +       if (*llen + 2 > datalen)
> +               return -EBADMSG;
> +       if (*llen > sizeof(longform))
> +               return -EBADMSG;
> +
> +       memcpy(&longform + sizeof(longform) - *llen, data + 2, *llen);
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
