Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215418;
	b=iMpZgaHyznourk3S5MCtF3cmHpD8g3/kWYVRt5xn1tbcw9QpViil+jnYQihoRnoja7d5
	 BLXZPNXUv9b/j0sZZ82odL7PCylv2gf4iJhWkJTQQWl9m3fz9OeQ8eroMrsnqqTiDku7N
	 ycsIitOUqYsSz6lDQsy5m5phNmbHEtiwKc4iTtHOoXGtXLPRckych10TcdWIEaQCMLZAU
	 G4aNATNj0mlmSQw9oQwkCfkMPsguBfj0CfH4qYqhviQPvMKjlqpPGXY41BkcG06PdRYnU
	 ndxe2R1RDEQd0jxADuXL1dAMFovGj9RecUsRiUnxIoOYEBcFQJgRj78hkOeExVX44yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mPaNTaUhffwUt31vpz8b35YhZ3jr/13aSBn87W2fRPI=;
	b=iqs5y/bpUlMBhrrcMKXym6BtO88HPVapSH1IWXyI133EyMsR0TSgneSok1H5bIbir4KY
	 92Syx2L4Ny296k1o/dxB2x4EEjKb1ZZcRhq+DQCFOVwvit7lOgEvL2aI7WbWDxjpP/8R5
	 qeNtO5UQ67GdxdZCvD5YV+OMBZkI2fCOQp/eW+/BhaPT02ckhz61jKuKs5+aMyqMR00cU
	 VJ05wcCUHnpz7ywf/YkHD+KbjDMj5CNNVxTFTuoTPgBkTtba2dLe9F1j9LoTdCMF4uxGd
	 f9BHl69eb5VfJ0AOWV30X7+oMcCQ6fMT9UW4zRN5jrSgCBLpHtrZkb//gBBBc8nsMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0b4qT8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7766F606A329;
	Mon, 14 Dec 2026 02:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0b4qT8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F2B1F00936;
	Mon, 14 Dec 2026 02:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215418;
	bh=mPaNTaUhffwUt31vpz8b35YhZ3jr/13aSBn87W2fRPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0b4qT8JSLHtYXiQ07zYFlfKkhDPFQYbhZvWVaWF+ES7AawGE9yKaLVyeQfgTacCe
	 nx91kaZiTgwJ5zn0pWP5o0dMGW5FwRHRjnw8fdfZe7B8MxgXVQChEJUWC8EF6BjZhj
	 14INd0zZirqmV4n2JOqL9ERPd8tOsCy0wh60OpceQ81zprhCjMXtnOrqsGxBtu+LVD
	 NbjnXcLc+d0hVwOzW/Nw7ALqr5tgVs8/XA3ehp1pJv+tlEAna8u1gUSbVHX1aTL7nc
	 S7XfVKJRxlf2R4hz88B4XPtmqwh1WWKFRokYPN0ajEi8Kgi2WAp8HoUUSWQT6K9K76
	 54osDr7iu1uNg==
Message-ID: <sashiko-outbox-267650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/32] tpm: Allow persistent hierarchies in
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
 Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261214021420.1799762-18-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-18-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:30:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tpm: missing HMAC auth for persistent hierarchies in
  tpm2_create_primary()
--

commit 997e7c9b48a0692fc422a472642304c9bfe082f2
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm: Allow persistent hierarchies in tpm2_create_primary()

This commit restricts the cached NULL primary key name check and public
point caching in tpm2_parse_create_primary() to TPM2_RH_NULL so that
tpm2_create_primary() can be used with persistent hierarchies.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#sect=
ion-3.1.8

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index 030994ae73b28..3406c34fcce1e 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c

[ ... ]

> @@ -1334,14 +1335,16 @@ static int tpm2_parse_create_primary(struct tpm_c=
hip *chip, struct tpm_buf *buf,
>  	}
> =20
>  #ifdef CONFIG_TCG_TPM2_HMAC
> -	if (name =3D=3D chip->null_key_name) {
> -		memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
> -		memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
> -	} else if (memcmp(chip->null_key_name, resp_name,
> -			  sizeof(resp_name)) !=3D 0) {
> -		dev_err(&chip->dev,
> -			"NULL Seed name comparison failed\n");
> -		goto err_inval;
> +	if (hierarchy =3D=3D TPM2_RH_NULL) {
> +		if (name =3D=3D chip->null_key_name) {
> +			memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
> +			memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
> +		} else if (memcmp(chip->null_key_name, resp_name,
> +				  sizeof(resp_name)) !=3D 0) {
> +			dev_err(&chip->dev,
> +				"NULL Seed name comparison failed\n");
> +			goto err_inval;
> +		}
>  	}
>  #endif

[ ... ]

> @@ -1460,7 +1463,7 @@ int tpm2_create_primary(struct tpm_chip *chip, u32 =
hierarchy, u32 *handle,
>  	tpm_buf_append_u32(buf, 0);
> =20
>  	rc =3D tpm_transmit_cmd(chip, buf, 0,
> -			      "attempting to create NULL primary");
> +			      "attempting to create primary key");
> =20
>  	if (rc =3D=3D TPM2_RC_SUCCESS)
>  		rc =3D tpm2_parse_create_primary(chip, buf, handle, hierarchy,

[Severity: Medium]
Under CONFIG_TCG_TPM2_HMAC, does tpm2_create_primary() leave
persistent-hierarchy calls unprotected against a TPM bus interposer?

tpm2_create_primary() still sends plaintext TPM2_RS_PW authorization via
tpm_buf_append_empty_auth() without an HMAC session.  For TPM2_RH_NULL,
tpm2_parse_create_primary() verifies the returned name against
chip->null_key_name, but for other hierarchies that check is now skipped.

An active bus interposer can rewrite primaryHandle to TPM2_RH_NULL on the
wire and rewrite creationTicket.hierarchy in the response back to
TPM2_RH_OWNER.  A caller sealing a persistent trusted key then silently
seals it under the ephemeral NULL hierarchy, losing it on reboot.

Since persistent-hierarchy calls run after tpm2_sessions_init(), could
tpm2_create_primary() protect non-NULL hierarchies with a salted HMAC
session (passing cpu_to_be32(hierarchy) to tpm_buf_append_name(), as
tpm2_pcr_extend() does)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D17
