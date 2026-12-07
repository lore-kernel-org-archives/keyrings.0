Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670373;
	b=g7BpAFQOa6Asj/M037sEhXwzmxuqoOtl3aDwFjarfbVJN4nv5QBh3r9CfxPWkKSzGMHD
	 pexKyWJdnmUpZzEcwrxOFbfJeOmJ6sWPhvU7RYnkYqYN1gq4IeKk5rF4thDHrDhZhEA6Y
	 kAn1smsSRURszzI4qHQobf4Rl7qwbSUiRwzvEps7Dm+gPuU4KntLRwiTzgWJG2Cx9zOEy
	 Bkjj30Hu+oaT+xjZvk2nX5+va/TcrOzyMdHHUWpvpMunWYiBTVfAD+K08SnSkjgXDM8kO
	 +xIElWg0Dtjx1JjHE+UU4Y+6QOggn38estMbbkXOO9HwItEv2XH2zIujcwMD9Ilt51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RaW0rrBrm2aHWmeZzbyMCZDohDYqFyX20i+tVyrSaEg=;
	b=JiIWDnyW/UZzg8zfptVX8bPpa2r2I7d50eaR7jKhe4eusvQZg7md99RhfIyBEcDjrMDE
	 dBE1NdJO90ZNeMGG8Dj4w3p/qeZe28e4aoZhldacdrrubhnlEAL9g4naSBh1UjVmbvERG
	 kdAL30fWi9aHM9pfGkUvUCfYdzBJuft7mV2PTEWNeBPhqrkZpzCTo32zdRCBUWxz3DRrZ
	 5Cz1KtivcbaLp7tSe9Z0uZtgudAZptNr5TCAAWSV0OQWy0t+UxDkMisvLpm10OsaTjQNr
	 39k8IfA0Aq2cWCPpG1Wb0u3ynLi9CGzJdX/FD3ogLJG0xoezurVUap162wvMi7eLHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QojwTR5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F89606A31D;
	Mon,  7 Dec 2026 19:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QojwTR5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7016B1F00936;
	Mon,  7 Dec 2026 19:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670372;
	bh=RaW0rrBrm2aHWmeZzbyMCZDohDYqFyX20i+tVyrSaEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QojwTR5oiCanldBx0IyHJoBd8q0x4ZjQrmMkbrOm0IqejiuhmFNjXBcwo13e0uvVB
	 76zbQhIFuTeZupYwEx1vqCg5L0wkVhDndq0OsxR2Xe2n5ZNo1AtA/FVL3NB+MHLw2e
	 X37P36XxeOcRPH4h9pFo10GJ5OvtxPPvHvYMMPTxUqRLcn4dBrF95b6hpVTRW3XRpd
	 UnNGlwQz9uK4h96f949R2B18vIiZryaqZBYW74tLTG4Pvf4UFXoTtzdP6l1X1YiQO3
	 TgKZPfki+PyJ+rN6jK/Psamv7SgGpJKCw/9KYo3An+lxyScbQOGtrJoyC9+kN77X8O
	 oo6OrgZMWcdUw==
Message-ID: <sashiko-outbox-254821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/14] tpm: Export tpm2_create_primary()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, "Alec Brown" <alec.r.brown@oracle.com>, "Alexandre
 Courbot" <acourbot@nvidia.com>, "Alice Ryhl" <aliceryhl@google.com>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Benno Lossin" <lossin@kernel.org>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Boqun
 Feng" <boqun@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Daniel
 P. Smith" <dpsmith@apertussolutions.com>, "Danilo Krummrich" <dakr@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Gary Guo" <gary@garyguo.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Jonathan Corbet" <corbet@lwn.net>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Paul Moore" <paul@paul-moore.com>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Ross
 Philipson" <ross.philipson@gmail.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Tamir Duberstein" <tamird@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>
In-Reply-To: <20261207163555.1045690-9-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <20261207163555.1045690-9-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:06:11 +0000
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: tpm2_create_primary() kernel-doc omits exported API
  contracts
--

commit 0e119172333224de36e6358135dbdec3bd8c70ae
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm: Export tpm2_create_primary()

This commit moves tpm2_create_primary() and tpm2_parse_create_primary()
outside CONFIG_TCG_TPM2_HMAC, exports tpm2_create_primary(), and selects
CRYPTO_LIB_SHA256 under CONFIG_TCG_TPM.

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index 18d192735ca8f..89cf2665a9346 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c

[ ... ]

> @@ -1334,8 +1381,8 @@ static int tpm2_parse_create_primary(struct tpm_chi=
p *chip, struct tpm_buf *buf,
>   * * -errno	- A system error
>   * * TPM_RC	- A TPM error
>   */
> -static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
> -			       u32 *handle, u8 *name)
> +int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handl=
e,
> +			u8 *name)
>  {
>  	struct tpm_buf *template __free(kfree) =3D NULL;
>  	struct tpm_buf *buf __free(kfree) =3D NULL;

[Severity: Low]
Should the kernel-doc for tpm2_create_primary() document its caller
contracts now that it is exported in include/linux/tpm.h?

Unlike adjacent helpers such as tpm_pcr_read() and tpm_get_random(),
tpm2_create_primary() calls tpm_transmit_cmd() directly and allocates with
GFP_KERNEL, so callers must hold tpm_try_get_ops(chip) in sleepable
context.

It also leaves out that callers must flush a non-NULL returned handle with
tpm2_flush_context() (a NULL handle is flushed internally), and that a
non-NULL name buffer must hold at least TPM2_NULL_NAME_SIZE (34) bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163555.1045=
690-1-jarkko@kernel.org?part=3D8
