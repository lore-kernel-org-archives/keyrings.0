Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675694;
	b=Q4zj6ymQeTjBbF49kpLCM55s4Fm97xvp/uP3znlbJCT2JEbaZhZtTBllcU7QUKEu/fzn
	 lOdZTO915X3lFHcbtik4hcDeMA1YDsiTrYikCNY3rYlljiKlxAlOd3hrx7586I25cWN1N
	 hC4KD8DzchpKe1NFkqkGV1JuaEkws0f0mxjwcWXS1MNVadPtSPVSFiqNgH+9BG7d1N5UL
	 ut85K2WaV6ibpCDpE1YprHOscd5C3ffzknu4bhRgPimvF3N5/ZLUvqdO17cj4lwx4KdNX
	 xgnWr7VgB1chyp9GVbh5n5yFnRlEwosaiIVWfvFtsJtFzwJfgGg5cFHWOMQnJSLIXmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=G0ohVeHIaO6qDxcBOZIHsQ/XRkrgBS6LjelQzO7Y1Jo=;
	b=3osVLVitQNS133yZqlvsLqKuFEUwSbrPcRtSb2liUViqfF8sy62FVBU8SapdUYtSr+5a
	 fEQamUEzo9N0vBqiHZS9pdD/fbOuOQMLGD7mZzDUPfLGiObpcmjK2HRUIh5TjHZBfFGZ7
	 axswxQBhmtRzVbChI5XXjX/F7Z15/qIyQvg21zjLIQJj8ZkqI8vtBy00wzhRKiJfPxMwa
	 hALJ74ear/imCu8ns+67rFvgyQ8qiGHQj3TYX5vpo3chkmVzH6XfspWimM4AJiGdoGC3t
	 ZNpElgdupSuJpUnr/0y5hC7vsu6ExfpeXuSR2GsVX2WI6VqbA92cG2WaalB3TfU3k9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gawmMlY0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB8B606A32D;
	Mon,  7 Dec 2026 20:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gawmMlY0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50AD41F00A06;
	Mon,  7 Dec 2026 20:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675694;
	bh=G0ohVeHIaO6qDxcBOZIHsQ/XRkrgBS6LjelQzO7Y1Jo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gawmMlY0PybPKYUFgwt2h8IrCBycGqhabnGP4oNUqWX87eN6RO15qgBpIwX0x9nnw
	 FzYrWEG4hdgkqGETZZBr5jNaMQR+AicfRzCeby4jfPjPnPcOi8Kd3+/NnAu9RodoQ4
	 O3+W9V3JbyVcxeKrNzKExEjWMy2aG5geW5sHaPfAOk8w0XAEVfOyVRltLi1KPT8MfR
	 LeuzJsD7XPKbE7SdgL+YflYDJB2P+8A9E54yOUImrO308bxbccnddifHZ3YQRwLnil
	 RUutyhVH58ILrHRPDWxYC/mibiAYifivkCTvpJR03qhk+RBDybX3O2oPD23AkAazJR
	 cvqvE6lroZCOA==
Message-ID: <sashiko-outbox-255031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/14] KEYS: trusted: Replay embedded TPMKey policies on
 unseal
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
In-Reply-To: <20261207163555.1045690-14-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <20261207163555.1045690-14-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:34:52 +0000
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
- [Low] KEYS: trusted: mix of __free() and goto unwinding in unseal path
--

commit 1248f48b20c9f08dc4f97e8ebe9483e4101b611b
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Replay embedded TPMKey policies on unseal

This commit replays verified TPMKey policies in a kernel-owned TPM
session during unseal, flushes the session on all exit paths, and
rejects updates to policy-bearing trusted keys.

> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/tr=
usted-keys/trusted_tpm2.c
> index fae89855e7a3b..85f30d3542963 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c

[ ... ]

> @@ -776,64 +779,73 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
>  static int tpm2_unseal_cmd(struct tpm_chip *chip,
>  			   struct trusted_key_payload *payload,
>  			   struct trusted_key_options *options,
> -			   u32 blob_handle)
> +			   const struct tpm2_policy *policy, u32 blob_handle)
>  {
>  	struct trusted_key_tpm *private =3D options->private;
> +	bool auth_value =3D policy->auth_mode =3D=3D TPM2_POLICY_AUTH_VALUE;
> +	u32 policy_handle =3D private->policyhandle;
> +	struct tpm_buf *buf __free(kfree_sensitive) =3D NULL;
> +	unsigned int min_len =3D payload->old_format ? MIN_KEY_SIZE : 1;
>  	u8 blob_name[TPM2_MAX_NAME_SIZE];
> -	struct tpm_buf *buf __free(kfree) =3D NULL;
> -	unsigned int data_len;
> -	u16 blob_name_size =3D 0;
> +	off_t offset =3D TPM_HEADER_SIZE;
> +	u16 blob_name_size =3D 0, data_len;
> +	u32 param_len;
>  	u8 *data;
>  	int rc;
> =20
> -	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
> +	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC) || auth_value) {
>  		rc =3D tpm2_read_public(chip, blob_handle, blob_name);
>  		if (rc < 0)
>  			return rc;
>  		blob_name_size =3D rc;
>  	}
> =20
> -	rc =3D tpm2_start_auth_session(chip);
> -	if (rc)
> -		return rc;
> -
>  	buf =3D kzalloc(TPM_BUFSIZE, GFP_KERNEL);
> -	if (!buf) {
> -		tpm2_end_auth_session(chip);
> +	if (!buf)
>  		return -ENOMEM;
> +	tpm_buf_init(buf, TPM_BUFSIZE);
> +
> +	if (policy->count) {
> +		rc =3D tpm2_start_policy_session(chip, auth_value, &policy_handle);
> +		if (rc)
> +			return rc;
> +		rc =3D tpm2_policy_replay(chip, buf, policy, policy_handle);
> +		if (rc)
> +			goto out_session;
>  	}

[ ... ]

> @@ -889,18 +899,31 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
>  			struct trusted_key_payload *payload,
>  			struct trusted_key_options *options)
>  {
> +	u8 *decoded __free(kfree) =3D NULL;
> +	const u8 *blob =3D payload->blob;
> +	unsigned int blob_len =3D payload->blob_len;
> +	struct tpm2_policy policy =3D {};
>  	u32 blob_handle;
>  	int rc;
> =20
> +	if (blob_len && blob[0] =3D=3D (ASN1_CONS_BIT | ASN1_SEQ)) {
> +		rc =3D tpm2_key_decode(payload, options, &policy, &decoded, &blob_len);
> +		if (rc)
> +			return rc;
> +		blob =3D decoded;
> +	} else {
> +		payload->old_format =3D 1;
> +	}
> +
>  	rc =3D tpm_try_get_ops(chip);
>  	if (rc)
>  		return rc;
> =20
> -	rc =3D tpm2_load_cmd(chip, payload, options, &blob_handle);
> +	rc =3D tpm2_load_cmd(chip, payload, options, blob, blob_len, &blob_hand=
le);
>  	if (rc)
>  		goto out;
> =20
> -	rc =3D tpm2_unseal_cmd(chip, payload, options, blob_handle);
> +	rc =3D tpm2_unseal_cmd(chip, payload, options, &policy, blob_handle);
>  	tpm2_flush_context(chip, blob_handle);
> =20
>  out:

[Severity: Low]
This isn't a bug, but both tpm2_unseal_cmd() and tpm2_unseal_trusted() mix
__free() cleanup with goto-based error unwinding (goto out_session and
goto out).  Kernel Cleanup API conventions advise using either scope-based
cleanup or goto unwinding consistently within a function.

In tpm2_unseal_cmd(), buf is also declared with __free(kfree_sensitive) =3D
NULL at the top of the function and assigned unconditionally later with
kzalloc(), rather than defining and initializing it in a single statement
at the allocation site.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163555.1045=
690-1-jarkko@kernel.org?part=3D13
