Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407376;
	b=dgM3vjQ02E0PZuPrg1LA6ZZ90QwBVA6I+lpyLKV4JlvFXeRQYYEBNCp+WWp9P/9LnEuB
	 I7jL+gevJSaKirAbJyHkGIMijRxOOQuD9LoQ+ZugxyP0qkzb6c/0SpZnaGxHg087gX5RM
	 ldRR3CYdNvCj1ysV1NsY4AMhTDMim54O2boBtEO32H2KbsE0uyt83aF29vTu8Tc3io6AH
	 KBgn4AMr4ZrrYyQuWIRMQJKbgdf4cAzFwSHxhXHRsU4WZ3Z9q+k6SsG+3XCyLS3+HQM7c
	 2J2zEcSDx2tTBsYYo4TLCrD/Ex+frjnmvVZW1A+gOZyd4wOVdLK//6Otx0WKPGpMVjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407376;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
	b=juOYTiwEzqO2x5q4Vn1S951yGsmsjoOD4PHBHAaBGHBwyMdJrPCyTmh0PVEziCu+k10o
	 rpcFPCrbfQ4TSoSMiHMDRRQCQOg1Vt74sbPjDJrOvRQSFWqG6vc6uFR+g8oFajoCogvcp
	 kwmIzldizFBnaLDm+RxPIkzD85oblORMz+uoSil4jxnuc2LrByh5MTI2N/qxFTRpeT9jk
	 TbUzKUugxzrtYY6gHBob572RhgZcuWil++UZPuZBI42/2PZMB67orQkpcL6fTKRkwjTqh
	 irdcCfdK13he5AluxoEC27HmVlzFry/TTIu3CRwwbtGBt6/9LYiosUVN4AVI1aUpydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.win;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859E1606A32E
	for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 21:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.win
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-865be8e64d5so3077840a34.0
        for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 13:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407375; x=1799012175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=du+d4DF+ttKNKXJndz2lehA8ZNPHbDSDoxJ7b6LqENI=;
        b=ZN/MtEroqTCDj7YY/PLHxiz7wgyaGMDvD23AtQQ2Q9qDGw455vwfLnV10GQvrBYT9A
         OCrkshJt4pcw4qL6/v90xzc7pp4uLdIbt72fReLAXw2gJbgDgdkYXptW0bxeuZNRf4iH
         G+VmZxx3Nh+H/gggJM4HzbtwKnWLoYckQnR/47STvYLvXQLUanTR72hVW+KzJmQzTeVn
         9qcgd4ojtLHkPS3EDOaBIJuSMsTSLVfj6kdb4kyDbHcxEOL4BjQI3D+WkTmKngtUQ1Sx
         EUQSkR2jR4LpKVZM5qDn1Z5oiCNhg/VE0avoFSq6y7CIwQ9H69/+n7E+z5Xqxofu9SM1
         20MQ==
X-Forwarded-Encrypted: i=1; AL+hErHAFshC5jfVj1zaCVZqT9Yi6jvE72nL2BGW1rWaFjkk1FrwXEmEycjB3gLwVWPQEgMvlKSCsZTReA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPjktyxdo8Z5BZPAw1sqZ67Qxz1YvOmPWAWL29smZTihHo3Pub
	wkpp5NjSxYBpy5MMcZtV1d8pxTciXTnrxnoVsWuDsLFMPQhH3QH1rI5UbbxXSryfwgaY3Q==
X-Gm-Gg: AZFdTZeeK8mAzKmuUwAM52J5vRqEIg+HBiQ68wbLYuD5xwY46SzGQlbeI5WBV4r9ZrY
	4O5UkgJfPwEqdDoFXSZf9NmAPjeUtpOwMwMEZTDQmmmcOiiUwi9tGERX19m5Bm1ru+7rdLrfBUb
	5wWy4U4yMdVG5moRaU9cDQ/pCA9kGlwzLtlNriFt5Ftjds03OZGrrNzmb7m5ov+brgmhYwN0AD2
	/rxDlRRWGUYda9FPTBYjPa0hTetVLBeGku0kuxBztHsTYuuX66IF376iYsr3JIQnYO4NZmjK1/V
	4j+EcfXGbCu4lhM23sAErfQm9E89KTRjDEG2KNzFiF5QV+Jj5/9GUFv1iekaZkcd1q4eAS+3qQW
	550krlpLbhW/BKYPNaLEvgFz62UO/vGgL+ARpeJiHGDAbC9muYBe6MT3fetAwr08xKb6pl2zs5E
	J+dbLpderKzmJ2sgjTEuTNy4KjDbfA/1btbm2SJBWRX+atBDFSf5h463FisTlTvoFVttStgnWX8
	jU2Pn2ZRwSKp3CT+fG4IcShP/3/BWo67j4syp+e0DCcZ3U2lLb0Efl8lXpgkK3kpQ2kF9thLpse
	P4qxVQSEOhQitkejapH+gGZOmq192FQkq1gV2U/rcS0ddekzoiEKYum1f++535Er86Pp9NzWF8d
	ILsnwxweMeDZ5ZWleDihgJP96A/Q=
X-Received: by 2002:a05:6808:c122:b0:580:3236:674c with SMTP id 5614622812f47-589a2d380f0mr14506120b6e.25.1798407375467;
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com. [209.85.161.49])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664cfec9sm19161972b6e.9.2026.12.27.13.36.15
        for <keyrings@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:36:15 -0800 (PST)
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so2696755eaf.2
        for <keyrings@vger.kernel.org>; Sun, 27 Dec 2026 13:36:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEy4Gr/aaiVH8HJILVfvR6lYbUMgM9J5TmUR15/P6DD/kEUW+WC1vi8jkblUKAYCFYLdGXdN36htw==@vger.kernel.org
X-Received: by 2002:a05:6820:f014:b0:732:2911:9747 with SMTP id
 006d021491bc7-73ac78c34e0mr14422352eaf.64.1798407374824; Sun, 27 Dec 2026
 13:36:14 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226132834.3387637-1-rc4d5a@protonmail.com>
In-Reply-To: <20261226132834.3387637-1-rc4d5a@protonmail.com>
From: Ignat Korchagin <ignat@linux.win>
Date: Sun, 27 Dec 2026 21:36:02 +0000
X-Gmail-Original-Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
X-Gm-Features: Aa3M54qZRpGJp04stqJVJl3jDU2G78O0LD6dIFh_EEC3i00jQf7bESj_rO-_ag4
Message-ID: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 1:29=E2=80=AFPM Ryan Prinz <rc4d5a@protonmail.com> =
wrote:
>
> pkcs7_get_digest() hands callers the digest of a message's content.
> Its only in-tree caller, ima_collect_modsig(), checks module hashes
> against the binary blacklist with it.
>
> Since f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
> digestion it wants itself"), ->m holds the data to be verified for
> signature algorithms that digest the data themselves, such as ML-DSA,
> rather than a content digest: the raw content when the message has no
> authenticatedAttrs, or the re-tagged signedAttrs blob when it does.
> pkcs7_get_digest() consequently returns -EINVAL in the former case
> ("No digest available") and the signedAttrs blob in the latter, which
> is not a digest of the content.
>
> With authenticatedAttrs, pkcs7_digest() has already verified the
> messageDigest attribute against the digest it computed over the
> content, so return the attribute value in that case: it is the content
> digest under the signer's digest algorithm.  Without authenticatedAttrs
> there is no content digest, and -EINVAL is still returned as before.
>
> For algorithms that don't take the data directly, the exported digest
> is unchanged.
>
> Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digest=
ion it wants itself")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

Besides nits below
Reviewed-by: Ignat Korchagin <ignat@linux.win>

> ---
> v4:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v3:
>  - Resending unchanged together with a reworked patch 2/2.
>
> v2:
>  - Resending unchanged together with a reworked patch 2/2.
>
> Verified dynamically in QEMU against the current tree with a
> detached ML-DSA-65 message signed by OpenSSL 3.6.5 with signedAttrs:
> pkcs7_get_digest() returned the 107-byte re-tagged signedAttrs blob
> under the signer's sha256 instead of the content's sha256.  With this
> change applied, it returns the 32-byte sha256 content digest instead.
> The certificate in the message verifies.

Instead of this description it would be better to include the bash
script with exact commands directly in the commit message or even
better - add a kernel selftest.

>
> AI Disclosure: An AI assistant was used to assist with the analysis
> and testing. I have verified the issue, the fix, and the test results
> myself and take responsibility for this contribution, per
> Documentation/process/coding-assistants.rst.

Many developers use AI assistants now, so this disclosure is unnecessary

>
>  crypto/asymmetric_keys/pkcs7_verify.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git i/crypto/asymmetric_keys/pkcs7_verify.c w/crypto/asymmetric_ke=
ys/pkcs7_verify.c
> index dc9b69478a52..1a44b70ed9d3 100644
> --- i/crypto/asymmetric_keys/pkcs7_verify.c
> +++ w/crypto/asymmetric_keys/pkcs7_verify.c
> @@ -156,8 +156,20 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, co=
nst u8 **buf, u32 *len,
>                                  * intermediate digest. */
>         }
>
> -       *buf =3D sinfo->sig->m;
> -       *len =3D sinfo->sig->m_size;
> +       /*
> +        * For a signature algorithm that digests the data itself (e.g.
> +        * ML-DSA), ->m holds the signed data rather than a digest of the
> +        * content.  With authenticatedAttrs, the content digest has alre=
ady
> +        * been checked against the messageDigest attribute, so return th=
at
> +        * instead of the signed data.
> +        */
> +       if (sinfo->sig->algo_takes_data && sinfo->msgdigest) {
> +               *buf =3D sinfo->msgdigest;
> +               *len =3D sinfo->msgdigest_len;
> +       } else {
> +               *buf =3D sinfo->sig->m;
> +               *len =3D sinfo->sig->m_size;
> +       }
>
>         i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
>                          sinfo->sig->hash_algo);
> --
> 2.51.2
>
