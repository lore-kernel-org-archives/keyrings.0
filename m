Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216008;
	b=217ICKHmSMAnOoDaCqLt7gVqU/g8fzygvm9tHgIdMz+5dWiMhLHKg9IgU0RlqXN64esw
	 NYPbYYzfKIrfo0/Xm3MVYSc+UV1/je6YoNRm8IbQbBynadVjDX1R7dpUB/nmPVxvxbBl9
	 B9kgkjCio55VVIqLvdKtWxJV7kodgQL2yJpHcv06oLe9EfMd6SM1qRn19iTMM8Uf28U/O
	 2PwDMS3q/FtVi/XhpWzdp6QDVUx4rS1fPJAA/unwojJLrLtIvtXNID8uRzCOwDsxgfO9Q
	 +9TJOltx8W+V7agn8EMgRMIZ6RuRe4IuYw5qtYXjEJsdkUnsULsJ3BQL7GleylptthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VgO1Upbi/DLz1024in24Gv+ZcaKSKh+91byWBeyjS3k=;
	b=JlYI1Vk9lPG8G+4ZeQwa7B2MRFNKHJJDkX/JSW7RmDjb0Qp5jtS3n/mDLMkc6pnpaoov
	 +mkV6HtM/jX5KKhjW/15FJYkS04XgRbyR/0rAoAgRKTTgW4jnqsLwF9qnb55BtueMecPg
	 5HAX0GszlVhSP7QqaQH0DlUtFmt90FPlalsHdwBuTo6b6aYfagUkcrxYcp43RPsH8g1NW
	 eYMyxH/TlTPzM6FTX6V4u22WKNugqmxKdEqlpk226scLIvQeTcY96i/nr6FEIpZx3LcTv
	 h+5o5FndbNwLEBzOE0oS/FnI5TUyiwKhMTnz5Xde+RoQKBHD9E4NQIwMmUlFZsYr2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyLsJhba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052E6606A32D;
	Mon, 14 Dec 2026 02:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyLsJhba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938DB1F01567;
	Mon, 14 Dec 2026 02:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216007;
	bh=VgO1Upbi/DLz1024in24Gv+ZcaKSKh+91byWBeyjS3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YyLsJhbaTLrJnKrRyqoOCLG/WFM+w2Y8HThTlaYttfRxnN3HCFE8LMoZ4Ny/iFR/N
	 68CxvbDMXd7+n+GhK9zY19rGHTP5M7OdTi6V94FM4Ya05RsnCrzXxTy50XFr1Aa9aY
	 trB+3G3NusaNw+4G0Ar3vvvmKxYqfKd41b/1GI1LXINFT9YWOo9IYurLk3iA6vSVC4
	 h9KEpo1du8MsgpN8z25qF2yLc1zoIP+f9lowo4g6PnRKTeTBDSqvIc+wUKI6zBYYb3
	 +61XzZuE5WdJff/kLV7G9xAaws8PJLnKlSel+snfI94S4noOVJLo8538pVFKR4Wt0x
	 xPQ5Y9zW2g/4w==
Message-ID: <sashiko-outbox-267687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 29/32] KEYS: trusted: Support TPMKey PolicyOR
 branches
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
In-Reply-To: <20261214021420.1799762-30-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-30-jarkko@kernel.org>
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
Date: Mon, 14 Dec 2026 02:40:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] keys: trusted: declare __free() stack at allocation in
  tpm2_policy_verify()
--

commit eb3df75fa145527a8ee19a28eecf37f4a99232ba
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Support TPMKey PolicyOR branches

This commit adds support for TPMKey PolicyOR branches using PolicyRestart
to open branches and PolicyOR to fold branch digests during policy
verification and replay.

Link: https://github.com/jarkkojs/tpm2-library/tree/663d01da970c/crates/pol=
icy-language

> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/tr=
usted-keys/trusted_tpm2.c
> index c5c5659915820..64b0b551e2443 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c

[ ... ]

>  static int tpm2_policy_verify(const struct tpm2_key_context *ctx)
>  {
>  	/* TPM2B size, type, nameAlg, objectAttributes, authPolicy size. */
>  	const size_t auth_policy_offset =3D 4 * sizeof(u16) + sizeof(u32);
>  	struct tpm2_policy *policy =3D ctx->policy;
> -	u8 digest[TPM2_MAX_DIGEST_SIZE] =3D {};
> -	unsigned int i;
> +	struct tpm2_policy_branch *stack __free(kfree) =3D NULL;
> +	unsigned int depth =3D 0, i;
>  	int rc;
> =20
>  	if (ctx->pub_len < auth_policy_offset || ctx->priv_len < sizeof(u16) ||
> @@ -275,13 +344,41 @@ static int tpm2_policy_verify(const struct tpm2_key=
_context *ctx)
>  	    policy->digest_size || ctx->pub_len < auth_policy_offset + policy->=
digest_size)
>  		return -EINVAL;
> =20
> +	/* One root plus at most one new branch per command. */
> +	stack =3D kzalloc_objs(*stack, policy->count + 1);
> +	if (!stack)
> +		return -ENOMEM;

[Severity: Low]
This isn't a bug, but per the Cleanup API conventions, should stack be
defined and initialized in a single statement at the kzalloc_objs() call
rather than declared as NULL at the top of tpm2_policy_verify()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D29
