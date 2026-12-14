Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215904;
	b=vOu17FkUys1XbKATVKkqUcT7Lnbxa7uOgIRc5Xanyzqebgbv67BBN4Ym/ooH+D2WmDQY
	 iLg+odcJhI3s4UKHIXVEnfEHqqdV3y+91FEQmsKRUqByla7PHy7XjpTkEeatpkwajxKvg
	 3fAD9poiJQMoAuWR/G7j9rs6VuiMCJ8Si4T+e5NEaSTHAWYvfiCeS/Fz5fvY5HSKWbPOb
	 7LDtADu6ljFfbVsgpF0uaESx7Fr8IiQKY6rHN1BiJVcHPMrpRzfyFJP662vLSAZH+zXRv
	 g5JjZ4tQOmu3JafLC0y9t3b7wD0pYeoFf7/g+jOndh4+oxKRB39pr034cObJStrLuaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EOd6DYAt+TYuvdTbonxldUJ0v0AnShmfnvoBkpkNfjY=;
	b=256zqTzV7eSWxxe6TUVyr3oq54pKes/6lJ1BEFfFpxnUdui0+K0l1vpVxDRg9zlrAMRh
	 HHGQyfMrukE7BXZIt+vN+AP+5yk3vu2cLuDYQ+facFjnIH3uE1OS+i/AWBPDMVSHIUuqe
	 j0+Ji+8JP6nCvWQdhoQbjfPOzDhvYqH86bVqfK/+ozhpFnwVZFk45XfmKrW68A/b8mKUG
	 ugCk76pvDMXm4uevk0dtBgV3y6DEVb8jZ5wHvas4Vq/wPVEwO5t3ZGoDH4wZSeDbIvm6h
	 36rGEFFl4A+5V7U+BA3ode3nIrDWl92lUtoDbaThO/aDelmaaWO06jewkET3/LAw+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2g78OAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A248606A31D;
	Mon, 14 Dec 2026 02:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2g78OAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D452B1F00936;
	Mon, 14 Dec 2026 02:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215903;
	bh=EOd6DYAt+TYuvdTbonxldUJ0v0AnShmfnvoBkpkNfjY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m2g78OAevOswx+N7YJ1DYHqtzUko0vFkt09DV+U8xjAVggfedmWwPj4xElDKGrN1r
	 VeM5rxTpKdhapi31X1KPFGxMuhYHeW75CXfbNbXCnv+xXkcoP7H5WxE/l3FRtaPCEs
	 X8v33CZpTqEkj+fhCNkuIxszVPDBhkkF/MR7BjZ3dyOhBfYA7jFRg3otoG+ntBw4Gv
	 4ZdA18u1Sy1j/Z49X20AjDdaBy/DciBgG9PG/M964YP1jTq4JeRNlU1MvhHjdew0Oc
	 NEHRxHWIIQUPghXluHT47mpj25czGdCUhpt3GczQgkyDxinzTOMVIqBh3J2qnuv24Z
	 mlLaJHAJe6JaA==
Message-ID: <sashiko-outbox-267680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 24/32] KEYS: trusted: Verify embedded TPMKey policies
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
In-Reply-To: <20261214021420.1799762-25-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-25-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:38:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] keys: trusted: dual union tcg_hash_ctx on stack in
  tpm2_policy_step()
--

commit 70f07af3e39350b39889f6a448c18cc39b575e80
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Verify embedded TPMKey policies

This patch decodes embedded TPMKey policy commands and verifies the
resulting policy digest against the sealed object's public area.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#sect=
ion-4.1
Link: https://lore.kernel.org/r/20240524130459.21510-4-James.Bottomley@Hans=
enPartnership.com
Link: https://lore.kernel.org/r/20240524130459.21510-6-James.Bottomley@Hans=
enPartnership.com
Link: https://github.com/jarkkojs/tpm2-library/tree/663d01da970c/crates/tpm=
key

> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/tr=
usted-keys/trusted_tpm2.c
> index fc0ef9965a0d9..bbfb2923764ca 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c
> @@ -95,33 +97,219 @@ static int tpm2_key_encode(struct trusted_key_payloa=
d *payload,

[ ... ]

> +static int tpm2_policy_step(struct tpm2_policy *policy,
> +			    struct tpm2_policy_cmd *cmd, u8 *digest)
> +{
> +	const u8 *params =3D cmd->params;
> +	__be32 code =3D cpu_to_be32(cmd->code);
> +	u16 alg =3D policy->hash_alg;
> +	u16 size =3D policy->digest_size;
> +	union tcg_hash_ctx hash;
> +	u8 args[TPM2_MAX_DIGEST_SIZE];
> +	int rc;
> +
> +	if (cmd->code =3D=3D TPM2_CC_POLICY_PASSWORD)
> +		code =3D cpu_to_be32(TPM2_CC_POLICY_AUTH_VALUE);
> +
> +	tcg_hash_init(alg, &hash);
> +	tcg_hash_update(alg, &hash, digest, size);
> +	tcg_hash_update(alg, &hash, &code, sizeof(code));
> +
> +	switch (cmd->code) {

[ ... ]

> +	case TPM2_CC_POLICY_COUNTER_TIMER: {
> +		union tcg_hash_ctx operand;
> +
> +		/* operandB || offset || operation, without the TPM2B size. */
> +		if (cmd->len < 2 * sizeof(u16) ||
> +		    cmd->len - 2 * sizeof(u16) > TPM2_MAX_DIGEST_SIZE)
> +			return -EINVAL;
> +		tcg_hash_init(alg, &operand);
> +		tcg_hash_update(alg, &operand, params, cmd->len);
> +		tcg_hash_final(alg, &operand, args);
> +		tcg_hash_update(alg, &hash, args, size);
> +		break;
> +	}

[Severity: Low]
Can tpm2_policy_step() reuse hash instead of allocating a second
union tcg_hash_ctx (operand) on the stack?

Each union tcg_hash_ctx is 208 bytes (embedding struct sha512_ctx), so
keeping hash and operand live alongside args puts 480 bytes of buffers on
the stack in tpm2_policy_step() alone.

Because tpm2_policy_step(), tpm2_policy_verify(), tpm2_key_decode(), and
tpm2_load_cmd() are single-caller static functions, inlining merges their
locals into one frame that can exceed the 1280-byte FRAME_WARN limit on
32-bit builds with CONFIG_KASAN_STACK.

Computing the TPM2_CC_POLICY_COUNTER_TIMER operand digest into args
before initializing hash for the outer policy digest avoids the extra
208-byte stack allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D24
