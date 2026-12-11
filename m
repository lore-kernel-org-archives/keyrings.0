Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024812;
	b=lOmUgpJZDqAepMNuT5YVVyxSeUul7KETZmlwvvrILOtaROZ0KFF1JCY+sXY4Duv2wqki
	 k4ILAb2Ks8neFw2sANnRmRBr7QkRGHYvxFpukdj4Xb/AnefoInAVPSW6BRkXsFcJv6P3T
	 InBVL6ck+VCx4zY2E38inYktB/YZydPfKZ/dAeMrQc0peHA4hx1etTMnaJDZ9RCTH9lKT
	 fUAOOITdVKMHv+8FEO3wMtkQ9lHNufW2jgVY3nyE4jCF1Yi5h2FwO0weuLpn/7WmxhqWE
	 XGyazI5zs4uUhgXI3q+bWXO6Uo0qX72NvDXZoTTSArf5olSu7SrOKE7BxHMwF+kkGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024812;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9TWdSfsFKWdLx7S4BVLUkqXHRlXOiwCM8b/LjOlwQV0=;
	b=vN6Myd0bKx3xzy7Y/gi3ZEja1H2k69khIZaoNe6He8YEUGkuTy2m8qFb8jQ+1si7XVxr
	 ZTfX2M+lKRjnHVQJBodsyCfNNeV+T8Oh4/Xv6Vp+4OQhTiLzaPwpU3F2sJHjofhBWQ2mN
	 EbyhINM5ae7s7Eiig304RxBnsM4pdTyrfr08clzBlHfsZAz6ly54utWO0DSL9JfSWYoSJ
	 GPjiyDfUJ7IYXpkK/3Dz69whLV8qGprzZT+HfBGN+nrQbS9LEl2jx0YnxsNvBmXEuz9by
	 enJbu0q2wT33XLFWIFKtmNltohOeoysRmiYKdWLeg8clE/T09IEiTTOxx6YPhfi92Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0sBCGwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF748606A31A;
	Fri, 11 Dec 2026 21:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0sBCGwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0BC1F01562;
	Fri, 11 Dec 2026 21:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024811;
	bh=9TWdSfsFKWdLx7S4BVLUkqXHRlXOiwCM8b/LjOlwQV0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c0sBCGwcmrsr9LDxI05QHDtXi9Lau0dxPykWUVxubBlPreWIRajFYrQR1YW0o1sEI
	 KPgma9ar7adyKAIYdDqo7yhUqD+QKGUsdyepF5c5rfln+RztpE3bEtdTDFSULs4gvi
	 7TCIfav40netG148BEzglPGnl3wIwa5Sal+rwQ8QbK5UvLeGov7uLLuGwhH3bp25+4
	 BuY+XH8Nsx7KZ6InH7gwvHWf97vEXh20C2f4BmQr2OWYRTckfVeSUcGYn0NqWAbv/t
	 jz4unCfmtuOkthUfZTMMmTBqE/ubS1XuwvXycJp4qY+sBWDIs9cdaI2TJVGHW1el/a
	 HUZnq3Knuf3Jw==
Date: Fri, 11 Dec 2026 21:33:28 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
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
Message-ID: <20261211213328.GA189652@google.com>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> [...]
> > > Note also that all the HMAC values are computed over short
> > > messages. Re-expressing those as one-shot operations rather than
> > > incremental ones would make that a bit easier and slightly more
> > > efficient as well.
> > 
> > So basically allocate a fixed message buffer of max size and copy
> > into it before doing a one shot HMAC over it and freeing?  Yes, we
> > can do that because our longest HMAC sequence is roughly 4x the hash
> > size (so a 256 byte buffer for sha512).
> 
> There turned out to be no efficiency gain with this, and we compute
> hashes over the entire command body anyway, so it's easier to verify as
> a drop in replacement if the current form is kept without allocating
> and cleaning up a consolidated buffer.  The way it works is that a new
> tpm_hash.h is doing the switches and with a constant hash and code unit
> proximity, the compiler seems to do a good optimization job at reducing
> unnecessary conditional branching.  This could all be moved into lib,
> but keeping it in tpm allows us to use the TPM algorithm number as the
> switch rather than having to flip back and forward between crypto and
> TPM algorithm numbers.
> 
> I will note this is still a technical regression because I can't make
> sm3-256 work (the lib routines have no hmac equivalents).  However, I
> don't think I've ever bothered to test it anyway and I'm sure the
> Chinese contingent has enough AI power to fix this is they care.
> 
> I've checked it in a VM against policy coded keys with sha1, sha256 and
> sha384 name algorithms, so I'm fairly certain it's working.

Looks fine at a high level, though I would suggest making sure you
*really* need all four of those algorithms including SHA-1.

crypto_shash is still available too, of course, if you really want to
use it; I don't think it's fair to call having a new option a
"regression".  Of course, crypto_shash is harder to use correctly than
it may look; the 2024 patch series that you linked to got it wrong.  And
your submitted code had to avoid using it anyway because each operation
needed a new HMAC key and thus a new crypto_shash.

No one has needed a HMAC-SM3 library interface yet, and country-specific
redundant algorithms are to be discouraged.  It could be added if ever
really needed anyway, of course, given that SM3 is already there.

HMAC being considered separately for each algorithm (unlike the hmac
template which accepts arbitrary algorithms underneath it) is a feature,
since it helps people avoid making the mistake of pairing a legacy HMAC
construction with with a modern hash algorithm that directly supports a
MAC mode (e.g. SHA-3, BLAKE).

(Some years ago, you could request "hmac(hmac(sha512))" which would
crash the kernel.  An interesting, though predictable by now,
consequence of arbitrary template composition support.)

- Eric
