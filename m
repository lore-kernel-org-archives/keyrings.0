Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281192;
	b=PC3c6WxfxECxJoE0UoRUetWN+ad6Y4HWdFhIkNRZc5wGGp5msvHxtvlGzuGdQoT9fm3k
	 EOE6cCuiqnOuXTnTICTB893SUSvCLErMEDXCwOrtIyk1aU+5pDBjhl6g+6Zv9GERjb3dt
	 P5eTrtMHPlkbX0VlB2JwoeVS7fGDuEcUrisNcoc9jTFYJoQRG9XvsczH1ef3rcJmXqJ+k
	 6OiZRTphI8dqMRwOc1/Ack4f2elMYZwXIWGv7uysAKbrmAgbjcPYOxunDFo9hROdF03lQ
	 d3koCWUJ0Z37SJaFJX6V3A8nx1w322JpnR4ABV9MxZ6nyN8PHbQa0P4XukLnDgwvXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281192;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jCl8KaDECNoFlA3wKg/Q8jM30T+7Z58laVEf5Kf6ZnA=;
	b=nIFRpG19SAnObfrh33IrMjhcZxznKniUmyyngQh4mFR7V8bqUKS0Xy/PNJ1s9jt7cX+d
	 TBciloNdbp0XGjrMSUySiOmygu6Rs2+4kVRvfkm9SBAPXT/rbkxQPJ0cu8y2K8EG7e4gi
	 K78/c4Aa5RlxHhaI6T2DxAySVi9eCMbNLBxXG5t5gQd0IGG9hMegMwP5gwaMeMfz+OPpT
	 UUdxbnnICnesIT3M1EntxLxcoljLpyVFvaem5HB2E7s18Liam1eacGbI013y/h29nM6PX
	 ATe2wK+sP8zIYj1nTZkhZ+3sp6+Vcygef5fVVIAUroYIZbp4COZu6q6hIx0t2tfvHZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evz01w+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3FFF3606A336;
	Mon, 14 Dec 2026 20:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evz01w+a
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4E44D1F00936;
	Mon, 14 Dec 2026 20:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281191;
	bh=jCl8KaDECNoFlA3wKg/Q8jM30T+7Z58laVEf5Kf6ZnA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=evz01w+ajHQ5+9sMHZvsx+LLh8qLY3Pba6Hr+kTovGrfXvNXzWfLXndeLyYma5QQu
	 fUnNKf7hUOEVJtF6IVWu3FcFqL9xbg6CYSv8Kl1hf3fVi0R9WmxCo142QJ1v/lrkQo
	 0CvmwNm/4Pj5clEal6P+EcF2102vD6g1DEXcbRr2QFfilZtyvaA4zjOwx2dBweHFUm
	 XGWDarJZArLayHCyY0coRPjIAnEQZRbKMR+DUypMRDqNVTEoomXjUylKsD2RIu5ghC
	 ns8NP89DM+8uDePVOiRClepFg6ZdqCW7SrS5T0xq2/zcLy0E3Bk2lzCx8TVIivunY/
	 OUEF/xCt0TpfQ==
Date: Mon, 14 Dec 2026 22:46:28 +0200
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
Subject: Re: [PATCH v2 29/32] KEYS: trusted: Support TPMKey PolicyOR branches
Message-ID: <ayBVpJ7BogKMC5m_@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-30-jarkko@kernel.org>
 <f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com>
 <ayBT319uW3J5ajJR@kernel.org>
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
In-Reply-To: <ayBT319uW3J5ajJR@kernel.org>

On Mon, Dec 14, 2026 at 10:38:59PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 14, 2026 at 01:43:56PM -0500, James Bottomley wrote:
> > On Mon, 2026-12-14 at 04:14 +0200, Jarkko Sakkinen wrote:
> > > A PolicyOR digest alone does not tell the kernel which assertions to
> > > execute. Follow the tpm2-library policy compiler: each branch starts
> > > with PolicyRestart and the closing PolicyOR supplies the ordered list
> > > of branch digests.
> > > 
> > > Verify each branch before replay and hash the concatenated digests
> > > without their wire lengths. Skip the remaining alternatives after a
> > > successful branch and try the next one only on an assertion mismatch.
> > > Also accept a single path whose digest is in a PolicyOR list.
> > > 
> > > Allocate the branch stack for the root and at most one branch per
> > > command. Keeping the digests on the kernel stack exceeds the default
> > > frame size limit on i386 with Clang.
> > 
> > The current ASN.1 spec has no PolicyOR statement, largely because it
> > already contains Signed policy, which is effectively a mutable
> > implementation of PolicyOR ... and you can make it immutable simply by
> > shredding the key if that was the desire.  The reason is it's simply
> > easier to add single policy strands to existing keys one at a time to
> > make up the complete OR policy ... which can't be done with the true
> > policyOR because it has to be created all at once because of the lack
> > of mutability.
> > 
> > However, if PolicyOR were to be implement, it would be implemented
> > identically to how signed policy works using the authPolicy sequence.
> > 
> > https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-5
> > 
> > except that the prefix in 
> > 
> > https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-5.1.2
> > 
> > would allow for the PolicyOR as well as PolicyAuthorize (and the prefix
> > would become mandatory).  That way the same mechanisms would easily
> > work for both.
> > 
> > You can see how this works (for PolicyAuthorize) in the original policy
> > patch posting:
> > 
> > https://lore.kernel.org/linux-integrity/20240524130459.21510-7-James.Bottomley@HansenPartnership.com/
> > 
> > Where most of the added complexity is processing the signatures and
> > looping over the policy strands is quite easy.
> 
> I'll extend to PolicyAuthorize as it does not require a lot and is
> important, and retain Or.

This came up also at work where the infrastructure would be used for
school laptop provisioning (for upper secondary / high schools at 
Germany and Finland), and PolicyAuthorize is required.

So yeah, let's do both, and give robustness to choose for each use
case.

Br, Jarkko
