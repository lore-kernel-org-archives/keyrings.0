Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132436;
	b=CdUC/cqWYL/yTXYlJEj+LzEcm7muTj9rO1vB1rnWosyS0/+qBycdw3U5nbNkk7KeFlyF
	 8wk5BQ4MxW4eitWzzRCmI8KhqeoPowacD6uaLpJ7bMppL6Gk/vgvp40N1vwMp60nnRfa+
	 6SXmDkk0x9rE96zLCM87Kzar3emFM+3DNJF79iSNolDczZYnbKH+Zd+ywtk2PC1/TZEHQ
	 PgJ/NIsUXgqMgTs1WPal7/BFO9veAIg4kEs2gXAw3IgLXGrhQtDf/V6RdL9jyWaLY97tN
	 sva24XFpXNkzzcSCMfakZ+7pk2kuZt2YY/tiVjWd12eid9bCNC404vSBQM91aUc3wnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XSGAqPozSjkkYUb8cBJwFtZeKTJhIoHU/f0iwsIs4VM=;
	b=QBvt/w8+Dc01OdquvNSLbyRmMK4d366Z8TtAP28lw17nK+Z6Y0QYv2IA67EdE5ySZUVl
	 kovDUGDHXFpeV72VEKW3PqrzI85rl8gVE41NDL3PjWMHRifPaX9HSIQ4UA28sW48KEo8M
	 Jnkim+evrRZMu/Nsqh+G3VarVTuWCARAdVFo9Cuss8I92QDkto8hSHGmIbKLhTqhV/lzX
	 V2uOs2LhZ70DJ5VGv04kLfBJBqhHCc2swBB+maThtMivPLdqBkJFGpLjSYcAdM7v42ER8
	 XBwvJfmLJJXdverXZxs4ys4M4Mr7lmy0R5jonwmNYsVgv1DijQtGcNSrvqI8ZlamKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l9/b7CT+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44939606A31D;
	Sun, 13 Dec 2026 03:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9/b7CT+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67DBC1F00936;
	Sun, 13 Dec 2026 03:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132435;
	bh=XSGAqPozSjkkYUb8cBJwFtZeKTJhIoHU/f0iwsIs4VM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l9/b7CT+K7pxW59UQevgErKHgsKCeoFMpLFg7eT+Nl6NnD6LUIIh8dGb1zkxKrMeT
	 U6+l9WvHxNKzLRO88gAAtD/At7bB3qRPbrg6mZ4Thz/aHL207vSweqxb90D624ltsj
	 5r5QNZ6au45SB/wrIhZoNiDkBZ6AVAe//MsySEmE1rbWEcj1BK4e/VlQIoFOmzlNXH
	 y72/WvOSNVfvkcuv0O6gzepVOinTbLZUpebHSdVIxcQnT/BRao4TwVTma7kldwghtZ
	 VmuUmwcouKhdCDy4jPdW7vCgpmW0edXDjYMhFSkcsHYzOaqIcnApO+QoJbWFcExOVy
	 34qK9hBMoheMw==
Date: Sat, 12 Dec 2026 19:27:13 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH 2/2] tpm: Replace CONFIG_TCG_TPM2_HMAC with tpm.integrity
Message-ID: <20261213032713.GA2120@sol>
References: <20261213002951.116290-1-jarkko@kernel.org>
 <20261213002951.116290-3-jarkko@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213002951.116290-3-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 02:29:51AM +0200, Jarkko Sakkinen wrote:
> CONFIG_TCG_TPM2_HMAC enforces distributions to calculate the feature
> cost by the whole spectrum of computer hardware.
> 
> Introduce a new kernel command-line option:
> 
> 	tpm.integrity=1
> 
> The default value is zero.
> 
> The already pre-existing tpm.disable_pcr_integrity is retained as an
> override for TPM2_PCR_Extend.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

The new command-line option is okay, but this patch also removes
CONFIG_TCG_TPM2_HMAC.  Are you sure this feature should now be built
into the kernel for everyone enabling TPM support?  From what I
understand, it doesn't hold up against much of its threat model due to
the unauthenticated key establishment and the additional attack surface
(e.g. missing bounds checks) if the TPM responses were to actually be
controlled by an attacker, most use of the TPM in Linux bypasses it
anyway via /dev/tpmrm0, and it caused major performance issues during
the brief time it was enabled by default.

So even if left off by default, I feel there would be a lot of people
who just want nothing to do with it, and do not want the bloat and
pulling in CRYPTO_ECDH, CRYPTO_LIB_AESCFB, and CRYPTO_LIB_SHA256.  So
the kconfig option still seems justified, unless I'm missing something.

- Eric
