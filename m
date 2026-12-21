Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835134;
	b=lnXWu2qUv9ZD3M2yuizegQjsQmdQc4lWn0x8O7t9ymMjl8lyC0iWadbgPoG6TgUukemS
	 UdxDiYUmZFgLkT1cf7xRWczFSNemkGW9ndcApQd4uVdAo11Ijui19eH7AKfKOcrxO5bB6
	 9cL+ZRY2uGGcdU7K+X4GZchQI3DGbTieF2MzD0+5kdSYE4qrbpRnAw0M9gcfy458tZDsn
	 txF5/ZlLZ24hWNM20YoHPMHCPgWVlFIO9aenIanT1nGf2ulOTQ7FCUl2GPNCPsAxByZ2l
	 4K4F5ODknmIJv1JouIKrjwEWhkWrai0ylESRTurg1ysjtkTT4Jmm5qW3bV7Ry3hRbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835134;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L95zVghnvXKoJDG5S28ekhx4iDa1cZqYReZGgRI/9ow=;
	b=xDEJU91ZG3c3WlBHctG6ULGTr2AuWy6xCzbx8AUSSJeEj45P8hCU4L5cXL3Cz9cj4gJJ
	 KRL7wSEkLeFDzs3aK4PulM29zJGmiIRTvdi1rMlRSYqrowxf4nseeoOUKkDIZ8sg8TsCe
	 nDm9Nn8QkVBYwdTVpKnarz2MUhMeuyY0I+UruQUaL+VPTWgziucBkU+uIR7FKZ94HWZ+c
	 AQzLchhF1ajXj5Hgp6TZ0rjReb7rusgHrfV34j3a3FU1j82ZHxyn08nBWqwWw/fmZV0fm
	 2fNeULpiZ+Ut9cnJImzqEVeLJVTsqI49jQzjyg3SwEKUMkFTRHrZgB5hIqHc9v/V0yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsLFbKFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E4E26606A31A;
	Mon, 21 Dec 2026 06:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsLFbKFJ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 02ACC1F000D9;
	Mon, 21 Dec 2026 06:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835133;
	bh=L95zVghnvXKoJDG5S28ekhx4iDa1cZqYReZGgRI/9ow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lsLFbKFJrn3cyk+g5aP5wvGAZ2E7rMeXIQn4JmiIm3oXaln1rnTTGH0Z/8cngG1Xm
	 g1dev2gEW3HscY010cULs8GXKxKyxnmLJKkPk0hx8YTPhJ6xcArD4mTRsQ4Tfvg8kD
	 myQh7aaaW+vftJUFJH3f6I82B5LiW9e0xOCOX1f/3myOXTouC7yXae3z2csZz/z8WT
	 WC2cpysoxnzjpzdyajm7FjMRoh58yVT6WmXPys+P5hc9IDW/Gab2r1IzdBVamZ6r0p
	 0oY1chr2QkuEgthGUb4P6UuU9qetx+d/rj9bOUhFQCvHWkw4bzWr4zx1zPYQVrJb2/
	 FmlZHc+0VFaJA==
Date: Mon, 21 Dec 2026 08:38:50 +0200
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
Message-ID: <ayjJemnoihTr7HfF@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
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
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>

On Mon, Dec 21, 2026 at 08:14:15AM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> Gathered the patches from [1] and [2], with the excepton of tpm_tis
> patches, which are low-hanging fruit perf tweaks. [3] is addressing
> tpm_vtpm_proxy issues, including associated bug fixes.
> 
> BREAKDOWN
> =========
> 
>   01-02 Drain callbacks and release resources on probe failure.
>   03-04 Validate the NULL primary and the response session attributes.
>   05    Check public_len before reading objectAttributes.
>   06-07 Avoid redundant TPM_STS reads and defer the settling period
>         until the next locality request.

No Sashiko issues.

> 
> REFERENCES
> ==========
> 
> [1] [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
>     https://lore.kernel.org/r/20261220023749.2382873-1-jarkko@kernel.org/
> [2] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
>     https://lore.kernel.org/r/20261217235106.2732079-1-jarkko@kernel.org/

> [3] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
>     https://lore.kernel.org/linux-integrity/20261220174406.2545901-1-jarkko@kernel.org/

Neither Sashiko issues in [3].

Br, Jarkko
