Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667768;
	b=OC222T0+pLCBei3L7lS7Gy2G3Ml/2rz+VrHxNNo0fjaHbgIzoUbmlo1rCnWl6RAtdxeO
	 S0G9Ibh/IClx7zDL8J6MgQIRfTViMwDyZ4ioAC3uox/kBzmtfvkOCk6p6O+Bi9UOFeRla
	 6cNeQicwuKKfcZBlbWPQwBlrFGEajStpEUrpKKY++vT4BHsGwqqZP7ZWNeg7P2gef9Uee
	 qRZRxagNqEglK/P9CY7rPxYPiEhUBfU0QnJ0HPthgV7n3XbyqD/rAq63+WCMqKCsiwWx5
	 gEWtuaUmUTjlMIwP+qT23gMFprX02If58cDxIkneAEg/QumZ6viyTbpF7ZNS7YcKeVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OIacOsAnQYl4dEBl+H94gYytW2X/lyUY597V6Mnflbs=;
	b=AhfY9ENyZInJlrK7jbvsIz/th23jnWe0HzFFb7rnvGT85Xn69DGVOyFJmftfm8+ofwg0
	 0dzGKSWotzeA0L+UuHXEvDt4mYj+RIp491HyyEq5Yv6geZly1E4gPUIbwRc51LqHSzdYF
	 CD3bZ24R0ViwJTPcIRvcvPczDPABQq/8pnL/pssAQkcriqVAEOxTNTzWe3zrdXclD+2Lr
	 eUlavukSAtsbfZt3qMZU8y3YD//AeLBip6G4qfe0stx76xEWiZG5ZvnE3nnJc0rQoI/9X
	 ocaFr4CSgDlw0GJ0is6aa/6DBRKXo8xxvbtSxkX56MLaK1TsY94r0K3apFcl8vgF7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PW+fmI8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41BC606A31D;
	Mon,  7 Dec 2026 18:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PW+fmI8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BEF1F00A07;
	Mon,  7 Dec 2026 18:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667768;
	bh=OIacOsAnQYl4dEBl+H94gYytW2X/lyUY597V6Mnflbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PW+fmI8j4pPHfzseyMMwB6SnhCMTTZeUoP2ztIbVVeKRAtErMm3nDgzRAULe7v8gb
	 dVg3Hp+aiPG4yJly4Fg7TC7jOTdTHOuiIQNFYjL9YKSQw83Cf523wdiWHMvjpAg8fq
	 gIfgzVEQcNoddp4MxmugHfA6qgWjzEO8hHQ/eJ3DfRFL9wqM0Yx+5TjbnAGD68P821
	 dwD4hQZHoK9EmdKNmhirK2PbktYXGpBbLh75mLUVw07n4DmIwBAc2TDxgyhutxWCiL
	 ZtR/1WDNEyOFFcrpVEaOxd83UR+EhYbgM8ruwsINDy6WYeqcJ37W789Op6L61xCMca
	 hpjPL7X3EiUhg==
Message-ID: <sashiko-outbox-254720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/14] tpm2-sessions: Re-orchestrate tpm2_read_public()
 use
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
In-Reply-To: <20261207163555.1045690-6-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <20261207163555.1045690-6-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:22:46 +0000
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] tpm: missing handles bounds check in
  tpm_buf_fill_hmac_session()
- [Low] tpm: dropped session-end error note in tpm_buf_append_name()
  kernel-doc
- [Low] tpm: undocumented evaluation-order fix and changelog omissions
- [Low] tpm: tpm_buf_append_name() and tpm2_read_public() kernel-doc
  omit contracts
--

commit 860e9b68a2fbe73fee2ee85ea370525373d1ac3c
Author: Jarkko Sakkinen <jarkko@kernel.org>

> tpm2-sessions: Re-orchestrate tpm2_read_public() use
>
> Move TPM handle name resolution out of tpm_buf_append_name(), so that
> callers resolve object names explicitly before constructing HMAC-protected
> commands:
>
> 1. Export tpm2_read_public(), so that trusted_tpm2 can resolve handle
>    names, and store non-object handles in big-endian byte order matching
>    the TPM 2.0 handle Name definition.
> 2. Call tpm2_read_public() explicitly in tpm2_seal_trusted(),
>    tpm2_load_cmd(), and tpm2_unseal_cmd() before starting the auth
>    session, and pass the pre-resolved name and size to
>    tpm_buf_append_name().
> 3. Rework tpm_buf_append_name() and tpm_buf_fill_hmac_session() to use
>    the caller-supplied name and size directly.
>
> This reduces fallible exits from tpm2_buf_append_name().
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
In tpm2_read_public(), splitting "offset +=3D tpm_buf_read_u16(buf, &offset=
)"
into two statements fixes an unspecified evaluation-order bug introduced in
bda1cbf73c6e ("tpm2-sessions: Fix tpm2_read_public range checks"), which was
tagged for stable.  Should that fix be split into its own patch with a Fixe=
s:
tag so stable backporters can pick it up, or at least noted in the changelo=
g?

The commit message also omits the removal of the auth->name_h[] validation
loop in tpm_buf_fill_hmac_session(), and misspells tpm_buf_append_name() as
tpm2_buf_append_name() in the last sentence.

> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-ses=
sions.c
> index 7afcfaaf84d9f..ced5119614bf4 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c

[ ... ]

> @@ -163,7 +163,17 @@ static int name_size(const u8 *name)
>  	}
>  }
> =20
> -static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *nam=
e)
> +/**
> + * tpm2_read_public() - Resolve TPM name for a handle
> + * @chip:	TPM chip to use.
> + * @handle:	TPM handle.
> + * @name:	Buffer for returning the name blob. Must have a capacity of at
> + *		least %TPM2_MAX_NAME_SIZE bytes.
> + *
> + * Return: Size of the TPM handle name on success, or a negative errno w=
hen
> + * TPM2_ReadPublic fails.
> + */
> +int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)

[Severity: Low]
Should the kernel-doc for the newly exported tpm2_read_public() state that
callers must hold tpm_try_get_ops(chip)?  Unlike top-level exported tpm_*()
helpers such as tpm_pcr_extend(), it calls tpm_transmit_cmd() directly
without acquiring chip ops.

Similarly, the updated kernel-doc for tpm_buf_append_name() below omits the
contract that it ends the authorization session on failure.

[ ... ]

> - * Ends the authorization session on failure.
> + * Return: 0 on success, or -EIO when the authorization area state is
> + * malformed.
>   */
>  int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
> -			u32 handle, u8 *name)
> +			u32 handle, u8 *name, u16 name_size)

[Severity: Low]
Does tpm_buf_append_name() still end the authorization session on failure?
Its error path still calls tpm2_end_auth_session(chip) and tpm2_pcr_extend()
in this patch relies on that cleanup, so keeping the session-end note
(matching tpm_buf_fill_hmac_session()) avoids misleading future callers.

[ ... ]

> @@ -629,22 +616,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip,=
 struct tpm_buf *buf)
>  	attrs =3D chip->cc_attrs_tbl[i];
> =20
>  	handles =3D (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
> +	offset_s +=3D handles * sizeof(u32);
> =20
> -	/*
> -	 * just check the names, it's easy to make mistakes.  This
> -	 * would happen if someone added a handle via
> -	 * tpm_buf_append_u32() instead of tpm_buf_append_name()
> -	 */
> -	for (i =3D 0; i < handles; i++) {
> -		u32 handle =3D tpm_buf_read_u32(buf, &offset_s);
> -
> -		if (auth->name_h[i] !=3D handle) {
> -			dev_err(&chip->dev, "invalid handle 0x%08x\n", handle);
> -			ret =3D -EIO;
> -			goto err;
> -		}
> -	}
> -	/* point offset_s to the start of the sessions */
>  	val =3D tpm_buf_read_u32(buf, &offset_s);
>  	/* point offset_p to the start of the parameters */
>  	offset_p =3D offset_s + val;

[ ... ]

> @@ -705,23 +678,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip,=
 struct tpm_buf *buf)
>  	/* ordinal is already BE */
>  	sha256_update(&sctx, (u8 *)&head->ordinal, sizeof(head->ordinal));
>  	/* add the handle names */
> -	for (i =3D 0; i < handles; i++) {
> -		enum tpm2_mso_type mso =3D tpm2_handle_mso(auth->name_h[i]);
> -
> -		if (mso =3D=3D TPM2_MSO_PERSISTENT ||
> -		    mso =3D=3D TPM2_MSO_VOLATILE ||
> -		    mso =3D=3D TPM2_MSO_NVRAM) {
> -			ret =3D name_size(auth->name[i]);
> -			if (ret < 0)
> -				goto err;
> -
> -			sha256_update(&sctx, auth->name[i], ret);
> -		} else {
> -			__be32 h =3D cpu_to_be32(auth->name_h[i]);
> -
> -			sha256_update(&sctx, (u8 *)&h, 4);
> -		}
> -	}
> +	for (i =3D 0; i < handles; i++)
> +		sha256_update(&sctx, auth->name[i], auth->name_size_tbl[i]);

[Severity: High]
Can this loop read past auth->name[] and auth->name_size_tbl[] when handles
exceeds AUTH_MAX_NAMES (3)?

handles is a 3-bit value (0..7) read from chip->cc_attrs_tbl[], which
tpm2_get_cc_attrs_tbl() populates directly from an unauthenticated
TPM2_CAP_COMMANDS response.  Previously, the auth->name_h[] check rejected
any handles count beyond the handles actually appended.

Now offset_s advances without verifying handles <=3D AUTH_MAX_NAMES or
offset_s =3D=3D auth->session.  In tpm2_unseal_cmd() with a policyhandle an=
d a
blobauth ending in 0x00000049 (73), an active TPM bus interposer or hostile
TPM reporting CHANDLES of 5..7 aligns offset_s onto the real HMAC session
and reaches this loop, passing an out-of-bounds u16 slab value (up to 65535
bytes) as the length to sha256_update().

Checking handles > AUTH_MAX_NAMES and offset_s !=3D auth->session before
reading the session length would prevent both the slab out-of-bounds read
and silently hashing stale handle names if a caller omits
tpm_buf_append_name().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163555.1045=
690-1-jarkko@kernel.org?part=3D5
