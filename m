Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755013;
	b=AU4bqsVayyJEG5z701PQ72E5qI24eqTDcuODV+vsX6Ao4ad2P0mwggW7iaTsscXTOx/+
	 8pOd3OuBVi/keaD/0o3+ByN4kQZpoOGOM4PbY+zRDbZ1+5cWGsJS8vK4UHLN5oMP/i048
	 je4LzOSTv1g6UD6wyYHIn0bNQ4l9kodLLM0dPqMMxSuHPkZOXlr3VHn9GuSd/FTFy1oXs
	 K3v7Ei4ggRi6PZtexw68jFxeIkSm9LCHVgnT7n+RHGzwhwcbG/d/7xUJb+iBI114U9oGS
	 FNt/GqSMtiBxcGI8SzfcAm0HH2J1++YHypU4kb0yBhq+09I2M1kIOtiuEPZDXNFttDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755013;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7Uf8C1WwE3+4/Cl4v0qIZ8/YoQNu3cnW6RxHGGXlUFM=;
	b=iy4fgtbiWFFPhEl9BhUieYP2DXCuK11/oW1Po24V5STTsXphX0rhqzCEOfISNyPuQfzx
	 5Y+aftnMgC7MBZy/RqZur0JcyLDm7wPaU3Zf+/SUjDDhWc9R6SSUY/SUIP/YS9MgbWToa
	 aVzLwSYM2LbBPlEXtmNmrfYFAUziYp9WnN7jEf4tbLgPWNpglG3cxZh8t9rPLtTOCeFZk
	 Bp9ybyz/Y0lTJH15Uokk6cerLZKzrA/Yy1tXDv3qsx4V0nCNzzTJk7uIDevXpdpJPY2q7
	 hSaIpZi5L7b/YZ+0Wf5SpKFa2xRnt6kyB3X0Cnb0XI94XEh7MML3khP4ckiWvwUIV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbAEIAJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B042A606A31D;
	Tue,  8 Dec 2026 18:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbAEIAJD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 06E071F0092B;
	Tue,  8 Dec 2026 18:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755013;
	bh=7Uf8C1WwE3+4/Cl4v0qIZ8/YoQNu3cnW6RxHGGXlUFM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XbAEIAJDVGYkOSAg4Df/9D5fpDaPB30EgShbNKLAADgC+eR1tuCfkKFhhtM1AG9ap
	 gmz9N4YCsSajFmjPWOi+o7ohou9JJCdy7sq5vmUkvXvypAQmzV/ORKeCmfrJ8bWYnv
	 //4iSr2tltxyL+jiYErdLZIRqJbuZdOEm3yDuSGRpgAj6BIjpzRZ0iKQ8mqWfezvfh
	 Lips8zfw6/cCLUEB0nn9op6DOHHH4bUKh9mVHG3ibn/+YTHWn77DRf0gCHG53GqMkr
	 laaCd2i9WSIWHnx9Ibp6Kea2LYdFOAJQ2781GSiNtVPGI362wU+KJ1ArawgjPqTCZ4
	 qgsAt1oli9UVw==
Date: Tue, 8 Dec 2026 20:36:49 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>, Miguel Ojeda <ojeda@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <axhOQc0NIKVm4LEF@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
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
In-Reply-To: <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>

On Tue, Dec 08, 2026 at 09:54:26AM -0500, James Bottomley wrote:
> On Mon, 2026-12-07 at 18:35 +0200, Jarkko Sakkinen wrote:
> > OVERVIEW
> > ========
> > 
> > Seal data in userspace and load it into the kernel as a trusted key.
> > The TPMKey blob carries the policy alongside the sealed object [1].
> > This lets the kernel open its own TPM session and unseal the data
> > when the policy is satisfied. The plaintext stays in the trusted key.
> > 
> > By large all the implementation is derived using [2] as the reference
> > implementation, and cross-checking with [1] in order make sure that
> > all match.
> 
> It would have been nice to cover the history of this as well: Key
> policy was actually part of the original ASN.1 key handling patch back
> in 2019 (in a very rudimentary form) and the last policy implementation
> patch was posted in 2024:
> 
> https://lore.kernel.org/linux-integrity/20240524130459.21510-1-James.Bottomley@HansenPartnership.com/

Hmm... Let's see.

The history of this patch set roots to James Prestwood's patch set and
the TPMKey loader is based on tpm2-tpmkey and tpm2-policy-language. I
used those as a known tested references because tppm2sh is the only
tool I'm familiar and has the best spec coveerage. The head of
the patch set was cut down from trusted asymmetric keys.

So I think, if I got his right (can be corrected):

1. The previous work should be definitely listed.
2. The spec should be listed. It's the main reference.

This was good question because it reminded me of one issue I could not
solve in the Rust implementation, and since my implementation follows
that, it also has a one knob difference.

For PolicyPCR and PolicyCounterTimer, openssl_tpm2_engine encodes
commandPolicy in policy-hash order, while the draft says "TPM ordered
command body".

The other parts were interesting but I response them separately as
especially second take requires some weighting. 

Variable hash algorithms from your patches is useful but I think it
might have KDFa bug (not sure).

There's some features in your 2024 patch set that I think would
make sense (multihash at least). I will go through them with 
time and document and credit all the derivative work.

Thanks for bringing this up.

Br, Jarkko
