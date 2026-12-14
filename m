Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215971;
	b=Yr9ePjLs50DQlq99BwbXfvxlBgBZMOFWPA5o9mvTpp1+Au/BDGe27VuEO3HXu3I6kdkX
	 vvM21y77v1DZOBNleXBvZiJYG3nMBaGo8Xxnf2ECdoOA5E+eQ4dGpub5DE8EwE2HnTWbB
	 creFnEbxqW6QwWXhcc/zAU/9Fmq9sVxFRZggDMSZpi5E7dTCa+1TF3jev/cW3YIWgOG4b
	 3QZDsk0JfdvjCIHH1kepdqmvAEyQqzctuahg/9T/pRChYCEc90zh8/u4Lzl+t5zEwCWG7
	 x1id7dKFt0rR04WTTz8siUTo5mETDakDhwtR1s7s4j0f2a1eut4Cu582fZg4jcSgQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5gNUwo+pbq264a9ptXz1gAnBST1+KBrYU3oitlkzack=;
	b=Wl6qUMVdeqODTqIv5iTpIO9Cv6QsCx//1wZchjWgmpUDdSQ6unlryGreYQ/144jsnCjf
	 TL0/oHszOP+IcE1ISYPHolY+wO/wjnj8y254CQ0oZ35nN2fB+HALDDRa3M9R2Fx2USvdz
	 yVUU/AGhJCgw+UV34vcFBv7yW6ekxxZsIw1RTrgLlVX3ZDWwdy6dVB4DkITyqlLs/lZDN
	 qaWx3EJoxi2TIJPjhvOg/SbmDb8n3idI/zLXcAGYaPt+zNyVZfimElGU+EQkMNsDEv1gg
	 1boG9o12iFgugG+ALm8Pqf8hus27jPTizu4jlZUin96OdQi+IPRj5MWt8sBb2XdmYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqIUa85k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B64606A31D;
	Mon, 14 Dec 2026 02:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqIUa85k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221CC1F01563;
	Mon, 14 Dec 2026 02:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215971;
	bh=5gNUwo+pbq264a9ptXz1gAnBST1+KBrYU3oitlkzack=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IqIUa85k7HTRfl3ykkNs4rsg8iFzs1qFElxNIsp5Us7EU2gdrupwjCxYz82A899da
	 neOx/OdRqgY+cFNTXCuk0G+vYYN5LgLTkzIN1l1IhfGGbxlCNWaKJ8wzuNOUo71B+r
	 UYNasPyiO6Pq1mPPDBmOnapyIinPEA6l1Ato9veRLypMmmCoYPzCZIH3LL+eN/Gp15
	 r4D+n4NyARgAkqzcFnDnHUBkc1HJV31bdc9A/qGI7KyCTBIrMPHsmApgXUQdMhVkq2
	 qt2i83+jnVmTslZOTNXEjPmkIuJevMRGLDBfW/b1Ekq7e90Q83fhf65zn/MfapSaZz
	 NAKJdpbJ/80FA==
Message-ID: <sashiko-outbox-267684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/32] KEYS: trusted: Resolve TPMKey hierarchy
 parents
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
In-Reply-To: <20261214021420.1799762-20-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-20-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:39:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KEYS: trusted: unprivileged hierarchy parents allow TPM DA
  lockout DoS
- [Medium] KEYS: trusted: keyauth ignored for hierarchy and sent to
  empty-auth primary
- [Medium] KEYS: trusted: unauthenticated tpm2_create_primary() bypasses
  HMAC integrity
- [Medium] KEYS: trusted: tpm2_load_parent() runs before
  tpm2_start_auth_session()
--

commit a0d4cee29b18d827b2eaf2b62c7babe1154e521d
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Resolve TPMKey hierarchy parents

This commit adds tpm2_load_parent() to create a transient H-2 primary
when a trusted key specifies TPM2_RH_OWNER, TPM2_RH_ENDORSEMENT, or
TPM2_RH_PLATFORM as its parent, and flushes the primary after sealing or
loading.

> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/tr=
usted-keys/trusted_tpm2.c
> index cca18505cfca8..69d31be1a71b7 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c
> @@ -246,6 +246,45 @@ int tpm2_key_priv(void *context, size_t hdrlen,
>  	return 0;
>  }
> =20

[ ... ]

> +static int tpm2_load_parent(struct tpm_chip *chip, u32 parent, u32 *hand=
le,
> +			    u8 *name, u16 *name_size)
> +{

[ ... ]

> +	if (parent !=3D TPM2_RH_OWNER &&
> +	    parent !=3D TPM2_RH_ENDORSEMENT &&
> +	    parent !=3D TPM2_RH_PLATFORM)
> +		return -EINVAL;

[Severity: High]
Should resolving a permanent hierarchy handle require a capability check
such as CAP_SYS_ADMIN?

trusted_instantiate() and trusted_update() perform no capability checks,
so any unprivileged local user can pass a permanent hierarchy handle via
add_key(2) (through keyhandle=3D or a TPMKey blob).  tpm2_create_primary()
then sends empty password authorization against that hierarchy.

When owner or endorsement authValue is set, repeated calls fail with
TPM2_RC_AUTH_FAIL and increment the TPM dictionary-attack counter until
the chip enters system-wide DA lockout (TPM2_RC_LOCKOUT).  If auth is
empty, unprivileged users gain primary creation under those hierarchies.

> +
> +	rc =3D tpm2_create_primary(chip, parent, handle, name);

[Severity: Medium]
What happens when a caller specifies a non-zero keyauth=3D with a hierarchy
parent?

tpm2_create_primary() ignores private->keyauth, always sending empty
password auth for the hierarchy and creating the H-2 primary with an
empty userAuth.  tpm2_seal_trusted() and tpm2_load_cmd() still pass
private->keyauth to tpm_buf_append_hmac_session() for parent_handle.

On a password-protected hierarchy, primary creation fails with empty
auth; on an empty-auth hierarchy, TPM2_CC_CREATE or TPM2_CC_LOAD fails
with TPM2_RC_BAD_AUTH (-EPERM).  Either pass keyauth to the hierarchy
(with empty auth on the transient primary) or reject it with -EINVAL.

> +	if (rc)
> +		return tpm_ret_to_err(rc);
> +
> +	*name_size =3D TPM2_NULL_NAME_SIZE;
> +	return 1;
> +}

[Severity: Medium]
Does calling tpm2_create_primary() without an HMAC session bypass bus
integrity protection under CONFIG_TCG_TPM2_HMAC?

tpm2_create_primary() sends TPM2_CC_CREATE_PRIMARY with an unauthenticated
TPM2_RS_PW session.  In tpm2_parse_create_primary(), the hierarchy field
in TPMT_TK_CREATION is checked without verifying the ticket HMAC, and the
cached chip->null_key_name check is skipped for non-NULL hierarchies.

An active TPM bus interposer can rewrite primaryHandle from TPM2_RH_OWNER
to TPM2_RH_NULL (patching the response ticket's hierarchy field back) or
alter inPublic.unique.  TPM2_CC_CREATE then succeeds against an ephemeral
primary while the blob records TPM2_RH_OWNER, making it unrecoverable.

[ ... ]

> @@ -282,21 +323,22 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
>  	if (rc)
>  		return rc;
> =20
> -	rc =3D tpm2_read_public(chip, private->keyhandle, parent_name);
> +	rc =3D tpm2_load_parent(chip, private->keyhandle, &parent_handle,
> +			      parent_name, &parent_name_size);
>  	if (rc < 0)
>  		goto out_put;
> =20
> -	parent_name_size =3D rc;
> +	flush_parent =3D rc > 0;
> =20
>  	rc =3D tpm2_start_auth_session(chip);
>  	if (rc)
> -		goto out_put;
> +		goto out_parent;

[Severity: Medium]
Can holding the transient H-2 primary across tpm2_start_auth_session()
permanently disable the TPM chip here and in tpm2_load_cmd()?

With CONFIG_TCG_TPM2_HMAC enabled and chip->auth cleared (for example
after a /dev/tpm0 command), tpm2_start_auth_session() calls
tpm2_load_null() -> tpm2_load_context(), needing a second simultaneous
transient object slot while the H-2 primary is still loaded.

On a 3-slot TPM 2.0 chip with 2 transient objects already resident,
tpm2_load_context() hits TPM2_RC_OBJECT_MEMORY and returns -EFAULT.
tpm2_load_null() treats errors other than -EINVAL as fatal and sets
TPM_CHIP_FLAG_DISABLE, making all future TPM calls fail with -EIO.

Calling tpm2_start_auth_session() before tpm2_load_parent() avoids this
since tpm2_start_auth_session() flushes the null key before returning and
tpm2_load_parent() does not touch chip->auth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D19
