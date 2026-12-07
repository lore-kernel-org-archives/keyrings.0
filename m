Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674746;
	b=i3xg0TfB7nTIrs5W7cG1dHbLPNYSPN0+oefm9Ep7yX/W6tGRHCYx2oxw/loIibHGjcz3
	 De5AS+BvqIbzsalaRk4aB4OAcg5oOYRqpbaZN57HyzBnA79nVPlen5Bmm5vvgNyq4Ar/T
	 D9k6boH47Q1YWm7jEJOdaPrCxTpR6eX6D635ikbRrfx2yPOXtXyGYh/OA8PIEzLuGVGzb
	 PSY6Qva/KOe/VwjzWFTjp+EU+478XJZA9v5rLFuP2nHcceMpOB4ANnrJbx6GrQ0Jasv0t
	 grAkRVEiZWkR7/CqrAxjhRopHHvAVQuYhxPQM1JZi7R30CHScZSdMFZPYamtWxA/gjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aqZUQEBva4HjXIUrzyX1PrnWhfpwm8kHUDdGbK1CVjQ=;
	b=sT1hkVQP3DhDVitpP3J0rh7Il+KocHEZkvkKnA7+oDQfpZExvEQOlcZCYJ4N5QJrEfjg
	 VIuA5pkJSfgDyJKJtfnP/k2gTo4tNkxHq16yzcZ4gO9YWNgL/0SC0S6cOZXCuRFND2Mm2
	 7ER9tex26XZCLUNAq3gsROANmR8Ds8uyZR6pNUlnwsHk5AOmh46aagT8OMHnJpRGZLKci
	 SOycL1N322b8dPXAzUmwPsddECcGdLgRcCnm7S0e5KT4QQtZCUrdXHjojY0H34Tn/AknH
	 VYq7HgsEfWcIuFeIDDfR2B3ilx0D7sismDX4RoZpWOU/0dGx17M4zRuSoclIKGvYm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcxg3W8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7253606A31D;
	Mon,  7 Dec 2026 20:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcxg3W8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460001F00936;
	Mon,  7 Dec 2026 20:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674745;
	bh=aqZUQEBva4HjXIUrzyX1PrnWhfpwm8kHUDdGbK1CVjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jcxg3W8geepm9qMvscaiCMgjDRpz6R9cp5r73882eoMax1R20XllcTBUdYCDSDGvr
	 zPPGTtc4n+FrL1nQxkMW2QDg5luwG7+ryGtSXZaX4fLbTmoghS7g3EuFjcHKZWpFKB
	 aAqaXeg8mU5c4Zd3t57dTtTJUijHIW/oxm0r0Uvu8JyaGaImk/NiV3x9v6tNd0tuj4
	 0LO4kyLV47HN2kUz0fmLo727rVNQpeQHI0M4n0MaHMkrMCl7Qtm8Fx9Gn7R3+fCQK2
	 LFg8Z5FY5misKP9ekEhQmxk2r7P7/81cNt8WRCgfL7ofOgBZXL8O7ybS9adBpDhkEv
	 2wkWgqAQYrCyA==
Message-ID: <sashiko-outbox-254996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/14] KEYS: trusted: Verify embedded TPMKey policies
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
In-Reply-To: <20261207163555.1045690-13-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <20261207163555.1045690-13-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:19:03 +0000
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] keys: TPMKey PolicyPCR and PolicyCounterTimer parsing violates
  TPMKey spec
- [Medium] keys: trusted: authPolicy triggers TPMPolicy actions before
  rejection
- [Medium] keys: trusted: tpm2_policy_step() ignores locality
  intersection state
--

commit 2b52fb0cc8f49527bbe3afc3d7dbd38a101e9c17
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Verify embedded TPMKey policies

This commit parses embedded TPMKey policy sequences of up to eight
commands, validates their operands, and verifies the resulting SHA-256
policy digest against the key's public area.

> diff --git a/security/keys/trusted-keys/tpm2key.asn1 b/security/keys/trus=
ted-keys/tpm2key.asn1
> index d15dfcf593a5e..16d7f1f871ef3 100644
> --- a/security/keys/trusted-keys/tpm2key.asn1
> +++ b/security/keys/trusted-keys/tpm2key.asn1
> @@ -15,11 +15,11 @@ TPMKey ::=3D SEQUENCE {
>  	privkey		OCTET STRING ({tpm2_key_priv})
>  	}
> =20
> -TPMPolicySequence ::=3D SEQUENCE OF TPMPolicy ({tpm2_key_policy})
> +TPMPolicySequence ::=3D SEQUENCE OF TPMPolicy
> =20
>  TPMPolicy ::=3D SEQUENCE {
> -	commandCode	[0] EXPLICIT INTEGER,
> -	commandPolicy	[1] EXPLICIT OCTET STRING
> +	commandCode	[0] EXPLICIT INTEGER ({tpm2_key_policy_code}),
> +	commandPolicy	[1] EXPLICIT OCTET STRING ({tpm2_key_policy_params})
>  	}
> =20
>  TPMAuthPolicySequence ::=3D SEQUENCE OF TPMAuthPolicy ({tpm2_key_auth_po=
licy})

[Severity: Medium]
Can an unsupported authPolicy blob now fail in tpm2_key_policy_code()
before tpm2_key_auth_policy() runs?

TPMAuthPolicy reuses TPMPolicySequence for its policy field, and
asn1_ber_decoder() invokes tpm2_key_auth_policy() only after decoding
TPMAuthPolicy's children.

If the first TPMAuthPolicy branch contains more than
TPM2_MAX_POLICY_COMMANDS entries, tpm2_key_policy_code() mutates
ctx->policy and aborts with -E2BIG instead of returning -EOPNOTSUPP,
regressing error reporting for unsupported authPolicy keys.

> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/tr=
usted-keys/trusted_tpm2.c
> index a8bcb40bd50e8..fae89855e7a3b 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c

[ ... ]

> +static int tpm2_policy_hash_pcr(struct sha256_ctx *hash, const u8 *param=
s,
> +				size_t len)
> +{
> +	const size_t sel_offset =3D sizeof(u16) + SHA256_DIGEST_SIZE;
> +	size_t offset =3D sel_offset + sizeof(u32);
> +	u32 count;
> +	u8 size;
> +
> +	if (len < offset || get_unaligned_be16(params) !=3D SHA256_DIGEST_SIZE)
> +		return -EINVAL;
> +
> +	count =3D get_unaligned_be32(params + sel_offset);
> +	if (!count || count > TPM2_MAX_POLICY_PCR_BANKS)
> +		return -EINVAL;
> +
> +	while (count--) {
> +		if (len - offset < sizeof(u16) + sizeof(u8))
> +			return -EINVAL;
> +		offset +=3D sizeof(u16);
> +		size =3D params[offset++];
> +		if (size > TPM2_MAX_POLICY_PCR_SELECT || size > len - offset)
> +			return -EINVAL;
> +		offset +=3D size;
> +	}
> +	if (offset !=3D len)
> +		return -EINVAL;
> +
> +	/* PolicyPCR hashes the selection before the digest, unlike the wire. */
> +	sha256_update(hash, params + sel_offset, len - sel_offset);
> +	sha256_update(hash, params + sizeof(u16), SHA256_DIGEST_SIZE);
> +	return 0;
> +}

[Severity: High]
Does tpm2_policy_hash_pcr() expect raw TPM2_PolicyPCR wire parameters
instead of the draft-bottomley-tpm2-keys commandPolicy layout?

Under draft-bottomley-tpm2-keys, PolicyPCR commandPolicy starts with
TPML_PCR_SELECTION followed by an optional raw pcrDigest without a
2-byte length prefix.  A standard blob from openssl_tpm2_engine starts
with TPML_PCR_SELECTION.count and fails here with -EINVAL.

TPM2_CC_POLICY_COUNTER_TIMER in tpm2_policy_step() has the same
mismatch: it requires a 2-byte TPM2B_OPERAND length prefix before
operandB, whereas draft-bottomley-tpm2-keys omits it and derives the
operand size from the OCTET STRING length minus 4.

[ ... ]

> +	case TPM2_CC_POLICY_LOCALITY:
> +		if (cmd->len !=3D sizeof(u8) || !*params)
> +			return -EINVAL;
> +		sha256_update(&hash, params, cmd->len);
> +		break;

[Severity: Medium]
Does TPM2_CC_POLICY_LOCALITY hash the raw locality byte instead of
tracking and intersecting the session locality across steps?

Per TPM 2.0 Part 3, repeated TPM2_PolicyLocality commands intersect
standard masks (1..31) with the prior locality and hash the result.
For overlapping masks such as 0x03 then 0x06, this hashes 0x06 instead
of 0x02 and rejects a valid key with -EINVAL.

Conflicting locality commands, such as disjoint masks or mismatched
extended localities (>=3D 32), also pass operand validation instead of
being rejected before replay.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163555.1045=
690-1-jarkko@kernel.org?part=3D12
