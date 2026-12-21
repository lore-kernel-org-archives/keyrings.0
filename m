Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835713;
	b=uGVLwVgscdaIBzZh1TbGdZgAMSdC/aCiTpQ7LLqpkiOgtlY6JnJXWqwHRiC1l4vzQN04
	 ZyjkdJh1eXrICXL9QIuKHqefwBo4Y5Bb8RWA8ArkdKtUQ2Z7h55mMbS77d2KYlCExYCB+
	 cAEQ1DUzMI9XCMp0q3AdZkGWJX7VYMoFicuuhtqNlF/DFiFGFbZldwmAQD/AlKy1hpc/L
	 XLX2bgIP+HQB3EyKto9iV1LV/P2dXaqDvIJgjL+63JIIzjTqS1sV8OJxsiAHxZrxtYg1r
	 hnZ2sH7Sxb30MBWPUMwsgaQiYlUifWn+XuLkj+s2QwEXHQfUN/mWHi+tcew+HUElW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9X4i1saIk5A5MjGSnlye3INSTiqqpuoHsK9x/yIyjCQ=;
	b=Z/Zcn+/nZklZ21PJDNYN7i6iykmL4XAjr7+nbZfWx4Ycbo5vBywW8AbpJftyGCi+Kgv5
	 eOSFEb3YnoOVLbGo5G/0eS/Y6FC0+hgXyYo/HMPvKf/XlIpMjU0CeKiS5xR/HZxV8vxYB
	 EHdjjN6J7saH72XqqqGHYJXrh3titOzhTZ2AvBXW+uMfLrVmr579Bq7K/qKlfIki5vqDd
	 n0G7F6O6myIn2VoVgSUNeQFeDUN5c/uTQV6FomoSr8WYGk6fUMZ8ioU2Mpk2Pxbr5J4Ly
	 D1auydD0YnDbN5rwYKwbo2XFwEQbvANmZD2ZZ7AOtKYED1E3lBmrxnIp1OvrYxEfnvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYywTmwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 73668606A31A;
	Mon, 21 Dec 2026 06:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYywTmwn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6AA461F000D9;
	Mon, 21 Dec 2026 06:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835713;
	bh=9X4i1saIk5A5MjGSnlye3INSTiqqpuoHsK9x/yIyjCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TYywTmwn0l58fXHIkTyg1o8rrdNDoPR2soPGvd5f1TMWIed05en36mPIE4kgZKmPd
	 R6fLPbalpk5f+14TLmwJjWAFiZot6r2j3AM4ucHbvMx/KhdyqonsujZnoH9gjpdEp1
	 5cfhT1w+aHUDD22TrwSEm7bGD2x1bx335BqVKXuyOAHDiLvkELBEOLfagmJ5rkeIc5
	 JQsEcdiV7Nci7hRuanawc+ESv1bU3EKl191zgwqAL5q48wesRlteo9ZVf7qdLSaq4C
	 MQexmEMf6XWEIxe0P21Y0q/AkjkL6H1nFaxqGtKIE9/mV3EbDcjUeBnR7AglJaoCYr
	 v8HIK4CXq1KmQ==
Date: Mon, 21 Dec 2026 08:48:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>, Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Subject: Re: [PATCH 0/7] tpm: Unsorted collection of bug fixes
Message-ID: <ayjLvZi7qLw8uUuq@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
 <ayjJemnoihTr7HfF@kernel.org>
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
In-Reply-To: <ayjJemnoihTr7HfF@kernel.org>

On Mon, Dec 21, 2026 at 08:38:53AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 21, 2026 at 08:14:15AM +0200, Jarkko Sakkinen wrote:
> > OVERVIEW
> > ========
> > 
> > Gathered the patches from [1] and [2], with the excepton of tpm_tis
> > patches, which are low-hanging fruit perf tweaks. [3] is addressing
> > tpm_vtpm_proxy issues, including associated bug fixes.
> > 
> > BREAKDOWN
> > =========
> > 
> >   01-02 Drain callbacks and release resources on probe failure.
> >   03-04 Validate the NULL primary and the response session attributes.
> >   05    Check public_len before reading objectAttributes.
> >   06-07 Avoid redundant TPM_STS reads and defer the settling period
> >         until the next locality request.
> 
> No Sashiko issues.
> 
> > 
> > REFERENCES
> > ==========
> > 
> > [1] [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
> >     https://lore.kernel.org/r/20261220023749.2382873-1-jarkko@kernel.org/
> > [2] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
> >     https://lore.kernel.org/r/20261217235106.2732079-1-jarkko@kernel.org/
> 
> > [3] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
> >     https://lore.kernel.org/linux-integrity/20261220174406.2545901-1-jarkko@kernel.org/
> 
> Neither Sashiko issues in [3].

I'll send now stripped down tpm_transmit_cmd() refurbish, which now
depends neither on this nor [3] i.e., these series siblings, and
[2] depends on all three.

If that goes Sashiko clear, then all siblings are clear. If not,
I'll update it after new year.

I want to update only because I want these three branches in-sync
with this dependency structure before heading off to holidays.

Br, Jarkko
