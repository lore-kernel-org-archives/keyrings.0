Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668814;
	b=w7BCr9WQoQUxic6B6qZE6ye4eVwswl8Rh2gGUGuoJx5B3aiTg+zrParJ4mfJKrsLku3n
	 KELHYPrYstYAG9zXSv6/I+DiQ6yw2cian5K6lpMN5qhjYqWRqecoXHJyVnVtWfRgdHuVT
	 1VeSt4TtqqGfaKI7zBS4DmAZ8j5yc1j05AavrFy+3xsfjfXlwUIUJax13MG/Qk+mEgMcI
	 e6fRlXJYPpnJEdkvUN47cOf283bsYC8YbsS8ZpeGuFHOLtY1JLeiTQo0r2fqWr8qzfpny
	 7+0F76GKXn3aMuZzrRcnIxREEviqshw0gzyH7pTpLOjZdi0g4v6gFC5ATF7yEvAJing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Dv4JINwe9QYm1C4QAVZJWpoXXN384UpSijAXxVuncwY=;
	b=z1TMDcsFOCgc1jO96+IqqnIWRlXsGP0I33X9a3c3cyzM+qKep5x/xELQZLZVZlv9bze7
	 mjIvC85E/Teu+0chAXaby5LV0osibW7UgWC2cQWM2NX0lN3FSKA9qtENN871FwTOG372F
	 di/U3zC8Wqzcn7vt+au9/DItaAD+J8yVe4t5enPxNap7zTUzFzantxiNPBGLpkBg/KF27
	 k55Oq1N+zt9gpNkt6sHimUjkrCWYsUd4EbybL5RnxFKOSCRl/xW33WkIdvBfwMXt9HYYi
	 HEmx73cgEFvtPkSO4UeQscrDTKJBpjOWOtEwCJHdNZxaLcpgfWZ4MYtWYCG7Be2tn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba+AfRr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73D6606A31D;
	Mon,  7 Dec 2026 18:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba+AfRr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5AE1F00936;
	Mon,  7 Dec 2026 18:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668814;
	bh=Dv4JINwe9QYm1C4QAVZJWpoXXN384UpSijAXxVuncwY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ba+AfRr8zEVmp5gkLv7Vrg++bgOuo61q5jzspLewC9OU43eNatTh8JxKn6l0GiNGr
	 yatbbMdgJp9x1NkAnn3aqIVKOMKPJZ9FZzj1d07bME2t9ZwEFeA/VUQUJFjwTyLHAI
	 V1Zp7UK7KdQTUdfazOJMOAX8IOtA2lGfUB31/YgMoK3ronCv3TCLgNUppCile0ZrqB
	 CZdduP3ChTyzdN0M5N6pksqA3Edo1Z6kMyVbc5kpCPcGvVcLMjUfOIj5sGCIwSzS4C
	 5aCoOxf3pD2thfNA+UgPw29IgaH2xEWrbOW+H+OFyE/w/5jTmAfe6zrMkK/VjrYPCo
	 pFa0ZLAgdcaPA==
Message-ID: <sashiko-outbox-254756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/14] tpm-buf: Make tpm_buf_read*() fallible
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
In-Reply-To: <20261207163555.1045690-7-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <20261207163555.1045690-7-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:40:12 +0000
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
- [Low] tpm-buf: commit message misstates tpm_buf_read*() API and omits
  changes
--

commit 5a22d0720e2338e352bea557e9bfa69e1a3ac726
Author: Jarkko Sakkinen <jarkko@kernel.org>

> tpm-buf: Make tpm_buf_read*() fallible
>
> Make tpm_buf_read_u8(), tpm_buf_read_u16() and tpm_buf_read_u32() flows
> unambiguous, and fallible by writing the updated offset to @offset.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
Is the commit message accurate about how the tpm_buf_read*() API changed?

tpm_buf_read_u8(), tpm_buf_read_u16(), and tpm_buf_read_u32() already took
an in-out off_t *offset parameter before this patch.  The actual API change
adds a @value output pointer and changes the return type to bool.

The changelog also omits notable behavioral changes: dropping
TPM_BUF_INVALID and WARN() from tpm_buf_read(), changing the read failure
errno in tpm2_seal_trusted() from -E2BIG to -EIO, and adding buffer length
checks in tpm_buf_check_hmac_response() and tpm2_parse_create_primary().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207163555.1045=
690-1-jarkko@kernel.org?part=3D6
