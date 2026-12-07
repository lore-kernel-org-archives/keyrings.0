Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676192;
	b=hn3X8RRxK5EMgy09fl4hlEiU4Pb00RRBTo5RnbPBHSILU4+LySmS8TMBqnHF56EVgQ2O
	 AO4gqANhPRrP6dzpMeBoKOjOoXbdZJ0SYUB7vwEKf79TDwTP5NalHr6Mf2uV3lymxr1WR
	 p6jSvMq612BjWi5J9pMEkCfsk0AnQanaLUWAKfkl/Mst6jirPd4wrLp7zs5nDTDa3YVEQ
	 38Z8W4u7WHwTUFg4p+RNum4PcH3vqL/bR7njY6GCQEMORtJ60/YoOjAn1bkp/Jj43iPcJ
	 JqcXd/+Qog2TJBMDRLgmpQQpLHKDxm7nHYi2grUkSLoqxLQpYRMFKqANiSr2EJxcwvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=O2Wt1W6vTTryC/TzAubRSank8qBu3pBHfi9rZ6qELpk=;
	b=RUXGscsDtEYGWcgeIwwS6w/pTSoMS7d/RSxg0wppKdy+KXdcWLXKZqe1agImLXnxViSX
	 03RpHzgx3heMRjruiecA9tNgPQvYakZe22wzHbIDDPYAkLDbEdBIFP7j8cdAXz34Seqit
	 jq/7Bq2b5ApuhmoSCMCPfi60Qbb04OYb6tfHJ9XeFYHD4/l+uiiw7M2+D6WFFkIXj9CBZ
	 fEG9r3npSPpiX0IaYVqfFsHxoIl7nCAwsFgSY4kwCJZbbgRMB87H/62KhaunJr3/po9uw
	 sfKZDa+Z5jfdRaQG6NFO0xqeNwTULyrdwNDrpYRQyJeb4VHlf8zZJSP7mJBQNdBQ11w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTm+qcAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D221606A33B;
	Mon,  7 Dec 2026 20:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTm+qcAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D904A1F00936;
	Mon,  7 Dec 2026 20:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676192;
	bh=O2Wt1W6vTTryC/TzAubRSank8qBu3pBHfi9rZ6qELpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kTm+qcAxrHZzIOqbNtHtK8Z8uspEu1AZK4S9x+AhMt4mVTB81tCeb+uIVWlr/6nuR
	 ssbUBgurLFe1bxcrgNHBuLrmFlzJn+cPON+fkNye89IQAbNDiPWDip/bg15tDw9g5t
	 8DzXpwcIJ/YIWfsa7kGMFJwUwdiKJq470w3IpEHCixDiFPg3YLPl0Mvv97spH2zq0X
	 wfY2h37DAHG70p/UV44KmTbr89b/T+0vWDUUYSexEyczn2U9dXG29ygZ3tH5CgbTpL
	 sF6hbGnsyGMmAPPWg7HOvI5N5WKg68r9jB7Zpuaa2OwPtShnI16yCmpc5UuMUhdPNr
	 Kaq7MDm+6CD2A==
Message-ID: <sashiko-outbox-255052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/14] docs: trusted-encrypted: Describe TPMKey policies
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
In-Reply-To: <20261207163555.1045690-15-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <20261207163555.1045690-15-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:43:10 +0000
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
- [Low] docs: trusted-encrypted: authPolicy unsupported status and type
  omitted
- [Low] docs: trusted-encrypted: commit message omits non-policy doc
  updates
- [Low] docs: trusted-encrypted: policyhandle and keyctl update limits
  omitted
--

commit 01fe5399957d80164075251cd42f066960237e16
Author: Jarkko Sakkinen <jarkko@kernel.org>

> docs: trusted-encrypted: Describe TPMKey policies
>
> Document the supported TPMKey policies and supported policy commands.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
Should the commit message also mention the non-policy updates in this
patch?  In addition to TPMKey policies, the diff documents hierarchy
parent handles with transient ECC P-256 primary creation, updates the
sealed data length and emptyAuth description, and fixes the previously
swapped pubkey/privkey descriptions.

> diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Document=
ation/security/keys/trusted-encrypted.rst
> index ddff7c7c25823..5244e0878ea0b 100644
> --- a/Documentation/security/keys/trusted-encrypted.rst
> +++ b/Documentation/security/keys/trusted-encrypted.rst
> @@ -561,6 +561,11 @@ policy::
>      TPMKey ::=3D SEQUENCE {
>          type		OBJECT IDENTIFIER
>          emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL
> +        policy		[1] EXPLICIT SEQUENCE OF TPMPolicy OPTIONAL
> +        secret		[2] EXPLICIT OCTET STRING OPTIONAL
> +        authPolicy	[3] EXPLICIT SEQUENCE OF TPMAuthPolicy OPTIONAL
> +        description	[4] EXPLICIT UTF8String OPTIONAL
> +        rsaParent	[5] EXPLICIT BOOLEAN OPTIONAL
>          parent		INTEGER

[ ... ]

> +For a hierarchy handle, the kernel creates a transient ECC P-256 storage
> +primary from the TCG H-2 template with empty hierarchy authorization. The
> +kernel flushes the primary once it is no longer needed. RSA primary crea=
tion
> +via ``rsaParent`` and TPMKey import via ``secret`` are not supported.

[Severity: Low]
Should authPolicy also be noted as unsupported here, and should
TPMAuthPolicy either be defined or noted as unused?  In
security/keys/trusted-keys/trusted_tpm2.c, tpm2_key_auth_policy()
unconditionally returns -EOPNOTSUPP, so blobs carrying authPolicy
entries are rejected just like secret.

[ ... ]

> +When ``policy`` is present, the kernel can load the sealed data without =
an
> +externally prepared session. It validates up to eight commands and check=
s the
> +computed SHA-256 policy digest against the object's public area before u=
sing
> +the TPM. The sequence contains ``TPMPolicy`` entries::

[Severity: Low]
Could this also note that embedded policies cannot be combined with
policyhandle=3D and that policy-bearing keys do not support keyctl update?

tpm2_key_decode() returns -EINVAL when policyhandle=3D is supplied
alongside an embedded policy, and trusted_update() rejects keyctl update
with -EOPNOTSUPP whenever has_policy is set.  Since both features are
documented earlier in this file, mentioning these limits here avoids
surprising users.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163555.1045=
690-1-jarkko@kernel.org?part=3D14
