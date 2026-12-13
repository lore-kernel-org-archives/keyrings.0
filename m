Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136088;
	b=vjirEevvoKzx0KwyQIeOea2r9dJ+fDKQxGyAlUMNHB5u+afeKW8qJXQLBSQhuQKIGz4W
	 n7iH12Lb+zJ2FUOksw11yfv3DOV3BM4AhwcIkfXsyNKdzElo1OwVgcETeEi8LqETOH2b7
	 VI+EfkP0+onQRkvPn0mG3EQ2v9WhFG0qS2MjUarvniQGofUtnBTg7+WYQLdEe55XHTwTq
	 MbMg7R0DOz1FB/a3mGz2sze1jFLzqW4Bhc0dahA+wBgiV6tQzU572bLKDNt1sbOHom5Fi
	 h4ubsJnQOBDIDmBiAVnv7wfMtJnMAiZh30eOn9+WjkndLXnUO4UFxrPSQi/iX9r+iiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136088;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1F6sWX2PAev6mqTDjPThS8iaXP6nNe6Nxxt8l3nRVMQ=;
	b=djJ9Y7+cHnCbF4qiaE1kwT1cQWG0OprdYNQNESCJsZDF4gIjLOcjYGmOKEKaF6wFbwBs
	 orCKbmNvdCsDH60W1qEBaB7CJ/dBfQ4HSgaWou8g9Nmz4tgKyFj+wjKPQR8hBJ/6ap2vL
	 2ZMJ7SlNjDQh2cR3+sIA/H08bHxpMJVFz18LeqQlR+qvziuxxvNwOCcE8HGhZSRj5Yd72
	 vNPv60NjYE74mgAL6+g0nznnohCW/CafkV9d4JY035NljSBjrWBDJSF3r2yRqQUpGndms
	 tTUhics70RbYABqIpMSFCV7uJsDj6FSaQ0tBlvWJLWdbeZyuFyRsBVpeYP4uOGECD9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsV+nB2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 44F82606A31D;
	Sun, 13 Dec 2026 04:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsV+nB2B
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 56CCD1F01562;
	Sun, 13 Dec 2026 04:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136087;
	bh=1F6sWX2PAev6mqTDjPThS8iaXP6nNe6Nxxt8l3nRVMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HsV+nB2BUU+NIl6VH4TtZGAjsDPTCBm6uLgP1TJ27ckZLMNglYVdVjdU/V/wMrG5r
	 2HaS/GuHfauDRn/aos6xq3wStj71+SI21kFFf1SVvq2UpNEk4i+jtLP6tOa1bOGC+o
	 Haz47iw4ffmGhJ39bzZUdQd3Nr570SpzFKtlKFEdUNHoIOlNyOVB//sFoABvAt0NaC
	 68DtjGOR4uVXblFy3YdTUe5twu0T7GSE9VNm8oHG8xuQExwrR7i06t26wPe/Ndut2Z
	 wVR2Qhg0T9/nR7rukzO5gkbG4HTzX4eitKVuYNfWwGn2weGS7/iPTWK9gEPL0jZHYa
	 qYn70uSDmY38g==
Date: Sun, 13 Dec 2026 06:25:31 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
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
Message-ID: <ax4eOzPIqKMlWbN8@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
 <20261213002951.116290-3-jarkko@kernel.org>
 <20261213032713.GA2120@sol>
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
In-Reply-To: <20261213032713.GA2120@sol>

On Sat, Dec 12, 2026 at 07:27:13PM -0800, Eric Biggers wrote:
> On Sun, Dec 13, 2026 at 02:29:51AM +0200, Jarkko Sakkinen wrote:
> > CONFIG_TCG_TPM2_HMAC enforces distributions to calculate the feature
> > cost by the whole spectrum of computer hardware.
> > 
> > Introduce a new kernel command-line option:
> > 
> > 	tpm.integrity=1
> > 
> > The default value is zero.
> > 
> > The already pre-existing tpm.disable_pcr_integrity is retained as an
> > override for TPM2_PCR_Extend.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> The new command-line option is okay, but this patch also removes
> CONFIG_TCG_TPM2_HMAC.  Are you sure this feature should now be built
> into the kernel for everyone enabling TPM support?  From what I
> understand, it doesn't hold up against much of its threat model due to
> the unauthenticated key establishment and the additional attack surface
> (e.g. missing bounds checks) if the TPM responses were to actually be
> controlled by an attacker, most use of the TPM in Linux bypasses it
> anyway via /dev/tpmrm0, and it caused major performance issues during
> the brief time it was enabled by default.

TPMKey policies will bring persistent hierarchies.

> 
> So even if left off by default, I feel there would be a lot of people
> who just want nothing to do with it, and do not want the bloat and
> pulling in CRYPTO_ECDH, CRYPTO_LIB_AESCFB, and CRYPTO_LIB_SHA256.  So
> the kconfig option still seems justified, unless I'm missing something.
> 
> - Eric

Let's put on hold.

Br, Jarkko
