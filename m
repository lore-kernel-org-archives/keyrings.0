Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279950;
	b=q03ncfnq7cWMdOiQSxZjhJwBDtgMvZtPEYho5TbWg4hxwBh9PiHs19XkTgDpWEDF2UBF
	 fyfYRQcNDzKYzZFvmcaq4QRQhMbirMUbJNS/IP7p26NvMXAaeao8qZuyl80nIp57S2o3Y
	 DCco41iEQNOgadoYt4YdlwOA3UxY8ydpDi0LkFqrLnWi5vgMDkgiWYp+M17m6Gm4cDMg4
	 Ixcid8AvI7NAZ14ABTyZPGrc5fBhY7qv6zJd7zAWyC5C90IrXvVwH59qoiCO5QK4YIAQ3
	 gG/T6USOEKjMPhg0/qX/twVEgZksrwZzzs8m9LOMJTrnP/BZtg0439eUfQMegVo/oCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279950;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3yGpo8VwHt2VBkpnhU1XtAKywYJMKX3o6rOS/IV/Yx4=;
	b=xNBv9JlyrxYaG5w1gvu59yvP7IDhbuec4dxvY2WafRI06Kl+FjuXdFnndlA6Kbu1G5CN
	 9gEY8vVQ29Ng8qopdAfrGn+MMIiWJqYf+7EcivRddJPfNFekhxFxQVSvcyYN7SNxWtjdf
	 lO8Jj/cBlzfJIdIjeUmjh0gYF7jD8NZfNzr8NPODJzaCizFu0m37kXAfcJM32MDqKfGoI
	 yIHayelbCREez5z/hCR1v/b618522ykffQ4gUp8GL2JrpkKGnBeYStr3hyxRvqZ0XzMeK
	 hQHfeUin7QngjeYO/CWn/FX6siXUsV/JMY7CC4lKOH+Lai9bE3N4lH+LdurHAv2N4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFeRPJ8v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A375F606A31F;
	Mon, 14 Dec 2026 20:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFeRPJ8v
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F1C4B1F01564;
	Mon, 14 Dec 2026 20:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279950;
	bh=3yGpo8VwHt2VBkpnhU1XtAKywYJMKX3o6rOS/IV/Yx4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZFeRPJ8va5CUDXnM03uuiJTg81/istcXoa2ZZVMscUqx6Mx9NvtXaThMRbJgvid/O
	 zKdQ/rRMwaW6RYoEReKl/fOAjt2uUMloOROoSLNVLRiY6MOH2cCeb+PLPNm3tHDYvM
	 tu4OLa2aibNpmQAq93Q5WkZRZorxS9LX0mpGWVAgr2LOLr/4jVVhEWip76Pv49vFsG
	 dLO+qRyDS3+mhBl1OfAylwCer6+vJSYe2v29gm3wJnVBSZtaJc3fzIGfFn40ZWV4cJ
	 E/uNmK9yAp/VItrYJ56lBuN3nV0TKP1thwXyn4GGO1rAnzjtSrcFQGUgT6KLChD4WK
	 tiIX92dTwSLyw==
Date: Mon, 14 Dec 2026 22:25:46 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v2 02/32] tcg: Add hash and HMAC helpers for TCG
 algorithm identifiers
Message-ID: <ayBQyvMzTtz4yJan@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-3-jarkko@kernel.org>
 <bdd16bf5cbf9de3eae58be56302f96d8edcb4cf1.camel@HansenPartnership.com>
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
In-Reply-To: <bdd16bf5cbf9de3eae58be56302f96d8edcb4cf1.camel@HansenPartnership.com>

On Mon, Dec 14, 2026 at 09:24:32AM -0500, James Bottomley wrote:
> On Mon, 2026-12-14 at 04:13 +0200, Jarkko Sakkinen wrote:
> > From: James Bottomley <James.Bottomley@HansenPartnership.com>
> > 
> > TPM sessions and trusted keys both need to select a hash by its TCG
> > algorithm identifier. Put the dispatch in linux/tcg_hash.h so users
> > outside the TPM driver need not link against tpm.ko.
> > 
> > Provide digest sizes and incremental hash and HMAC operations for
> > SHA-1, SHA-256, SHA-384 and SHA-512 using the crypto library.
> 
> I think this should also have a selectable Kconfig option somewhere
> (probably in lib or lib/crypto because that's the dumping ground for
> things like this)
> 
> config TCG_HASH
> 	tristate
> 	select CRYPTO_LIB_SHA1
> 	select CRYPTO_LIB_SHA256
> 	select CRYPTO_LIB_SHA384
> 	select CRYPTO_LIB_SHA512
> 
> So any consumer can simply select TCG_HASH to enable all the hashes it
> contains (and we only have one place to update if that changes).  There
> should also probably be a guarded error in the header file to cause a
> build failure if a user forgets to select this.

Agreed.

> 
> Regards,
> 
> James

Br, Jarkko
