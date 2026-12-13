Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136226;
	b=NrcmtL6SauFM4tSc8xMVjFPZegjDRaAEzBeLGmftACRU6T1CmCYMgM6TzuUQD07h3gNA
	 PotL2MnvL+3GE2Q7e4JKoRoVVi87WDVZ7RdNRPnOmk1tFbSWXHDYmNNCPqQg3ls0vQNTM
	 YeXsfzuItvIza5BcDAEqc8gDlCdOrOVIBNIb+GLONdt1+L0WLtx1BtQhgoijoYUnIHdbH
	 BSHghb9p6Kkh0FDJDXVParQRluumhYc1Na8eboR8fuWRBho5FBrnjP5EA5F3RY2hIvDNU
	 mmuYIbMvpYZwUL2kssw4djkIXDChb++CILKSkdvrzzrkGhp6Mmx5ZtRad2pHIb/gZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136226;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YAJmeo7MzKe6Cd+Dsm+nyILR7/PZGdHi4d4Io9iJwIk=;
	b=Iykr9odQYp6TuyHXADT+TabWpJ2A/9/e4t7OxwONB9/2EcHtMylaiCR82qrk8QTCpUE5
	 N3nCIDHdKoGANvUBCizVKsRjhhUUjdXHRjZDY+fE1fMJ5xPytzQs5h8cMViiEizTafpMd
	 lnesrWv9rqfFP4XWyUCcn2YWUEQatGGB3moMElZg4fvNJ3aMsUa4hie2VXw/cQsnWuEEB
	 cHEur/vWJI6LeliHIZh59lYm4KppHr7cNHKh0kOhbNqkAObbVmO5t6JulW71TgFsq3oDB
	 246V5EFL4fW8ufsw30xncp/uooA2EE2QUXTKj3kyOqXfADe56lJ0BrxPMqs3pS9Lgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nl2T+eh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 58334606A31D;
	Sun, 13 Dec 2026 04:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nl2T+eh8
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 62DBA1F01562;
	Sun, 13 Dec 2026 04:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136226;
	bh=YAJmeo7MzKe6Cd+Dsm+nyILR7/PZGdHi4d4Io9iJwIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nl2T+eh8Q/67FzNXAZ1kBCCpsKzhmST2lTcK+GrT2ciWk9zeBfPQmV+9YF60XF1z0
	 yxrEBrGyDSz1wMLxphVjEPpwdF/7BbxCQdLwAppSNGwWdRTac37f3gdN0egn9nrI4b
	 0GKsFMwC1WylQF0W5t+jJ/ES1hJqzdb+oVRWU/RwhGuzjjx+4mW6aWVTBKP/rCPd3C
	 W5szrBRDHwtZFV2XZORjZxi9AI51PrjsMba+PibxW+NhSpztk6kNcuRucoJ8V6n8N9
	 F7zDZ8dpeQtSLoUhMllKx0sjsiaTsbHvHumsmBUVoA7rJYahz8S5BL2YBElLSDVWeE
	 XIzgyqQB1yLFg==
Date: Sun, 13 Dec 2026 06:27:50 +0200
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
Message-ID: <ax4exklFlsr79tuu@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
 <20261213002951.116290-3-jarkko@kernel.org>
 <20261213032713.GA2120@sol>
 <ax4eOzPIqKMlWbN8@kernel.org>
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
In-Reply-To: <ax4eOzPIqKMlWbN8@kernel.org>

On Sun, Dec 13, 2026 at 06:25:36AM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 12, 2026 at 07:27:13PM -0800, Eric Biggers wrote:
> > On Sun, Dec 13, 2026 at 02:29:51AM +0200, Jarkko Sakkinen wrote:
> > > CONFIG_TCG_TPM2_HMAC enforces distributions to calculate the feature
> > > cost by the whole spectrum of computer hardware.
> > > 
> > > Introduce a new kernel command-line option:
> > > 
> > > 	tpm.integrity=1
> > > 
> > > The default value is zero.
> > > 
> > > The already pre-existing tpm.disable_pcr_integrity is retained as an
> > > override for TPM2_PCR_Extend.
> > > 
> > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > 
> > The new command-line option is okay, but this patch also removes
> > CONFIG_TCG_TPM2_HMAC.  Are you sure this feature should now be built
> > into the kernel for everyone enabling TPM support?  From what I
> > understand, it doesn't hold up against much of its threat model due to
> > the unauthenticated key establishment and the additional attack surface
> > (e.g. missing bounds checks) if the TPM responses were to actually be
> > controlled by an attacker, most use of the TPM in Linux bypasses it
> > anyway via /dev/tpmrm0, and it caused major performance issues during
> > the brief time it was enabled by default.
> 
> TPMKey policies will bring persistent hierarchies.
> 
> > 
> > So even if left off by default, I feel there would be a lot of people
> > who just want nothing to do with it, and do not want the bloat and
> > pulling in CRYPTO_ECDH, CRYPTO_LIB_AESCFB, and CRYPTO_LIB_SHA256.  So
> > the kconfig option still seems justified, unless I'm missing something.
> > 
> > - Eric
> 
> Let's put on hold.

1/2 removes dead code, which is aligned on what you said.

Br, Jarkko
