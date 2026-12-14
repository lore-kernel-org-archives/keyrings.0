Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215916;
	b=QyELmt5PPHa/8yUhIahzHMhn8XRLrmy/dnk0hBDT3Yp11ak+RhOsWBZCKjExYYHfXzm3
	 GLMbY9vUYrkq169zcthqg09g54j/mtC3CsJ1xgTRo8gLEWY9kZp+2+FlAXtPHDSvJ5fV1
	 aYJw0NF5vKhhlw5Hp3NIQ9fMoYWpoKuY8SB4YnBxGP0cPvz8d3dD4TFF7L3bK1k6i73Xj
	 gz5Xg1iGVDpSbuYW+U8uq+NR7xHBEOsNtde0tUeOZwwiFGa4eQq5M6F59q/1Wii2FkrJC
	 63B62rAH/0qh6gCqgu0UTqUDRk+R/cvXr1UL2BusP8aHVJc4t2uptJY7rXjtmLvna0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215916;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KlQyGRh0Fa4EG90PS7PJ12WofOCG4ldFxnbLYO80G1o=;
	b=cvEABaZ/WcwZTxcMxEOnCqkNqbpK7mnqpl9ePLZVzbnYXtLXL/QQbKcfM1pl2JslFooI
	 SweHjdkmG9ZJDigfJwzCtlUpOEIEN8gtIMY5lXQxWJPj2i7jKcii+9V52FOpOPmxwj9KM
	 Eq7cmdYR9A4HtZGGycoZ+8Y4g9dUFKNIHtg9tsE2AnLB6XkUrvossbY4aQB3VKcjsjYe0
	 yxKPUsnZPFVVPAWCDhE1f4QTLLfg4PTnZLLPzJvU8Xt7kXJbzZQgvyuNUSSaCNMJHwGCK
	 LTdNMbld+EY+VuEmc0hdRwNO/MzZO7bctYkK5VKPGwZ3CMAZmPvW+dDERU0c2SSLPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpWYlcX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01170606A31D;
	Mon, 14 Dec 2026 02:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpWYlcX+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02E11F00936;
	Mon, 14 Dec 2026 02:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215915;
	bh=KlQyGRh0Fa4EG90PS7PJ12WofOCG4ldFxnbLYO80G1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mpWYlcX+/jOj90bNGRzCJ/tQMSkXI1oKfKwy1bQVf1fcN0kGHdEsT+EZO/rfxket4
	 NKxo745vMwOwInFIp8BcCfxCfqNjk894d5YhpbvSlFFs3aityLcZQStSPP0REG/ikZ
	 ItbEHDqKhH9TMYtQ8tm1H968GKnIPecPaLAeZbty7VO0QrS5KSOkhOHElbdDXBgBNE
	 AejBxNntng0hXwfI9FAgqL4BShSUyfIHadZG1wPq6Bydn4fgyhjycXeyCiAWHEKrWU
	 oAoOelMdl+rt/JeakFqP7azbVtWfoeWSErx1UuYftKdeeu3YJ7WnrK9D4tAXGjyWVK
	 KYQfRDHQb00Rg==
Message-ID: <sashiko-outbox-267683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/32] KEYS: trusted: Recognize optional TPMKey
 fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, "Alec Brown" <alec.r.brown@oracle.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Daniel P. Smith" <dpsmith@apertussolutions.com>, "David
 Howells" <dhowells@redhat.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Jonathan McDowell" <noodles@meta.com>, "Justin
 Stitt" <justinstitt@google.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Ross
 Philipson" <ross.philipson@gmail.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261214021420.1799762-19-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-19-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:38:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] keys: trusted: tpm2_key_parent() accepts negative/non-minimal
  ASN.1 integers
--

commit b30c3e2b06a635e2ade3e92aa2dd47ddf94e0fb6
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Recognize optional TPMKey fields

This commit extends the TPMKey ASN.1 decoder to recognize optional fields,
reject unsupported authorization and import forms, validate that the parent
integer fits a TPM handle, and propagate TPMKey decode errors instead of
falling back to the legacy blob format.

> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/tr=
usted-keys/trusted_tpm2.c
> index 0726d1e043f3f..cca18505cfca8 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c

[ ... ]

>  int tpm2_key_parent(void *context, size_t hdrlen,
>  		  unsigned char tag,
>  		  const void *value, size_t vlen)
>  {
>  	struct tpm2_key_context *ctx =3D context;
>  	const u8 *v =3D value;
> -	int i;
> +	size_t i;
> +
> +	if (vlen > 1 && v[0] =3D=3D 0) {
> +		v++;
> +		vlen--;
> +	}
> +	if (!vlen || vlen > sizeof(u32))
> +		return -EBADMSG;
> =20
>  	ctx->parent =3D 0;
>  	for (i =3D 0; i < vlen; i++) {

[Severity: Low]
Does tpm2_key_parent() accept negative and non-minimal ASN.1 integers for
the parent handle?

ASN.1 integers use signed two's-complement encoding, where bit 7 of the
first byte is the sign bit and a leading 0x00 byte is only valid when bit 7
of the next byte is set.  Without those checks, a negative value such as
02 04 81 00 00 01 aliases handle 0x81000001 instead of returning -EBADMSG.

Non-minimal encodings with a redundant leading zero (such as 02 02 00 01)
are also accepted.  Checking !vlen || (v[0] & 0x80) up front and rejecting
a leading 0x00 byte when vlen > 1 unless v[1] & 0x80 is set would close
both gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D18
