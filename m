Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215317;
	b=E7ykKz2pYWHySzP8RWwbV3AvTjWAVYwwLJhQwNscVeGVhE6ZydcuB60S/W3amkCwFk0n
	 qm72rm39FRlPE7QH9msgY9s8F8OSRuW2Bv3y3s/GZPyNR6hIvNyi3DSrGAG4bKzv4Q3q8
	 FC4O3oUKzlG17CJm6Amb1R3q7NitgURjh51NUb3jgS5T45GNvXk6JIPtkEDNZdcDNp6Gu
	 ctSe/w1gPADKYZysDwFrSxdy46E9pNWYwAWiEyqW2HupIf8x9G6rxt/UtgjfaqhvuFXWB
	 ALYyGki383OOUN+2z+ORketysMPM1JblCdkT5ZCsiqGaBDmr5aNUdogdPTgiOEJ+64g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eTpVzkAxrVawmVYlIuMhzJ76sy6yO+BSHbiBws5H7Cs=;
	b=ierPngmhRVptFfEfFyFwqjcbXQ4YmlQV5RIfpWfdMqzYsQpevujlmGyqJ53gM0sf3sDG
	 TvMQTreCdcVvwq2fPGpHE2qpAmcEEfUAqCy9HWUippZS47Zqoj2Z5MYMswHipcBnB+atf
	 A80Nxl4fVBjes8VsZtGPNTAxD2UUwZw7h/AuY8p3YoTLlZvfEdenaTX8k2p0MLGuJRgrR
	 t14zmAJScfmlLd2x2t9GFehgGk32FiofvKfxeUq/BWyCmtLVWfwGV4tIijX3A1ut7WhFt
	 R4X+YCJBDrI1bRV2sOJ0akqHWo9aTO15pv/MNE008gGG7o5mWYivdOQDh4kNXoFfOzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEIzU656;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6589B606A329;
	Mon, 14 Dec 2026 02:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEIzU656
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E55751F00936;
	Mon, 14 Dec 2026 02:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215316;
	bh=eTpVzkAxrVawmVYlIuMhzJ76sy6yO+BSHbiBws5H7Cs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jEIzU656bOtjUlI/TYu35sEtJdfrNY7gY5nQzexqGh5hh041gcspEADk79zKN51pA
	 p7hs8a9lC1M92FoVeGTgs+aV75BX7aCpt5v0zq+q3G9qD+lvIU+p+dmX9MgcIJRJcr
	 wrjvigUZdoM9YIglX1RfJ6+fYviFyvkhC1zXcMspouCHdnWUq0nOicS28nMphKUqUZ
	 OrCTBOCwS41I0eLHUVFS97DvJSxWXd3KxlBqDlVEB4UFIUl7uTlJwDFifvCdHBHLuP
	 +ZTVl6ISnAgzEuYHGCyAPLnSu8O5TfNllu5BNZ9Rv5r1Cx9Zgf9suG29HHbEgE4bR0
	 VoKr5P+bY+BiQ==
Message-ID: <sashiko-outbox-267641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/32] tpm: Use a static template in
 tpm2_create_primary()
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
 Khan" <skhan@linuxfoundation.org>, "Eric Biggers" <ebiggers@kernel.org>
In-Reply-To: <20261214021420.1799762-5-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-5-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:28:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: missing __packed on nested structs in tpm2_create_primary()
  template
--

commit 4ae667c429fd7d42feb3a91fe673d9ea9449cba0
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm: Use a static template in tpm2_create_primary()

This commit replaces the dynamically built ECC template in
tpm2_create_primary() with a static const packed structure appended
directly to the command buffer.

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index 5ab0c900a5472..51936aa81b5c9 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c
> @@ -1281,7 +1281,43 @@ static int tpm2_parse_create_primary(struct tpm_ch=
ip *chip, struct tpm_buf *buf,
>  static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
>  			       u32 *handle, u8 *name)
>  {
> -	struct tpm_buf *template __free(kfree) =3D NULL;
> +	/*
> +	 * User space must be able to recreate and certify the NULL primary.
> +	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
> +	 * template (H has zero size unique points).
> +	 */
> +	static const struct {
> +		__be16 size;
> +		__be16 object_type;
> +		__be16 name_alg;
> +		__be32 object_attributes;
> +		__be16 auth_policy_size;
> +		struct {
> +			struct {
> +				__be16 algorithm;
> +				__be16 key_bits;
> +				__be16 mode;
> +			} symmetric;
> +			__be16 scheme;
> +			__be16 curve_id;
> +			__be16 kdf;
> +		} parameters;
> +		struct {
> +			__be16 x_size;
> +			__be16 y_size;
> +		} unique;
> +	} __packed template =3D {
> +		.size =3D cpu_to_be16(sizeof(template) - sizeof(template.size)),

[Severity: Low]
Should the nested structs symmetric, parameters, and unique also be marked
__packed?

__packed on the outer struct removes padding between its direct members,
but does not pack nested struct definitions.  On ARM OABI (CONFIG_AEABI=3Dn=
),
unpacked structs are rounded up to 4-byte boundaries, padding symmetric
from 6 to 8 bytes and parameters from 14 to 16 bytes.

That inflates sizeof(template) from 28 to 32 bytes, sets template.size to
30 instead of 26, and appends 4 extra zero bytes to the
TPM2_CC_CREATE_PRIMARY payload.

Adding __packed to the nested structs (or flattening them) along with a
static_assert(sizeof(template) =3D=3D 28) would guarantee the wire layout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D4
