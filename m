Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025582;
	b=GzoZQ36yEsNOPKdR8eGU5BgyHFm4XvuKwQRqy2Dt5wGDmv003o9G5ELpbKSv6uHjVbrM
	 cGROuJKPM7zXv3Wp9S+tulsNynUSKt7IMDnHg3wictVdBEK/KtOFJ2+TRcMxSjrrpLb6j
	 +oow/rCPjRyf7DUiFrF8rNEdh3Hc0Ug2pDWK3DeNNAJIgxouzwutNBfuS6BzW7VMuB9+S
	 6dKWkCdqn6dlcYiCJ0NKw7lkk45lHvRow1CVAkw1OHCC3fdBTtC8YAMEs8uYDTrPxUCMS
	 +d7O7LiTjJ8WPVyZ6CjQoG3OpY+AdZ6XLQnHvq0ClTIdnrIcHejMMCn6k1TEpIxB1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=RK0LHtEJ5wOnZ1IfB8C3IqXuV9B5qpxCeQvfcOLcLNQ=;
	b=kumPVIToqUvq02oZLUS96Ul/IcFl8XHwys1HHLZAFAZzGCnmcR3Himh/ZqZa2UtwXZv6
	 YEwRHTEAU1abvsJvlkQw8/MhTtEJkfYUV0gZjgfznbQj4l4EGuHY50JOcLdgRV8MQ2MoD
	 xQJ/4j5tFFD5YS6lybTVCcNGo6YNb5ZFfms2GcETN5iBSrIZPn8p9dgjwoS4hOGpERVUv
	 0fYqIEv6FsLeCFf1qtGJ3QRWpCTsnU0D1Toz6ZK4csfGDl/cd37Ntdkk/EBjSAMbFu6ne
	 auYfeEJA2MAQIFVnibJqDx2LanmprdCTc5c38NW5WVwr6kFLryhsdP1AnbjTKWdKERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fs/i+qUx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 02A46606A31A;
	Fri, 11 Dec 2026 21:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs/i+qUx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4528E1F01563;
	Fri, 11 Dec 2026 21:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025581;
	bh=RK0LHtEJ5wOnZ1IfB8C3IqXuV9B5qpxCeQvfcOLcLNQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fs/i+qUxqDNfp4gfbVdul2ScYWgGXSgPzAOtDhMUGZWxL7vcuc66H5olxBpFunaQ4
	 ACQyr1oH9D8xAJltv+ho38icEOU2SrmT+3rdGpTHCCuuIr/SzQu/alPKHPjwUIVXJb
	 0oh9LE0j4CEXhoFiNIbNcyeJH2i/OLxuZz2QNiowMCFqVTgAL3wz3EOp7CiiJdAa5u
	 nwJ1t6boDOcdLhoCe/T6v0YYP+J8ndWndo40dTji0ISSmsc7njbzdfQP69CrY5qLrn
	 jHbiOJikUTej/XNb41qUNY1w3IeDNcG9cEzW82v8uexbM8bbE8zpJULVrEX9dZJRfX
	 6B0AiOcUgC6Ew==
Date: Fri, 11 Dec 2026 23:42:52 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Eric Biggers <ebiggers@kernel.org>,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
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
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <axxuXNwx3hGX8I5k@kernel.org>
References: <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
 <20261211203945.GL2497031@ziepe.ca>
 <axxgSiUbsQjiZsg5@kernel.org>
 <ae4d313f0c820ab0d283aa909a28f66285cdc7d9.camel@HansenPartnership.com>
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
In-Reply-To: <ae4d313f0c820ab0d283aa909a28f66285cdc7d9.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 04:16:51PM -0500, James Bottomley wrote:
> On Fri, 2026-12-11 at 22:42 +0200, Jarkko Sakkinen wrote:
> > On Fri, Dec 11, 2026 at 04:39:45PM -0400, Jason Gunthorpe wrote:
> > > On Fri, Dec 11, 2026 at 03:37:25PM -0500, James Bottomley wrote:
> > > 
> > > > > > > There a couple places coming that need to use the TCG
> > > > > > > defined hash numbers for hashing, it would be nice if there
> > > > > > > was some way to not have it tied to tpm2??
> > > > > > 
> > > > > > Well the TCG defined hash numbers are the ones the TPM2 uses
> > > > > > ... or did you just want a more generic function prefix?  I
> > > > > > mean it's doable, but the algorithms all have a TPM2_ prefix
> > > > > > as well ...
> > > > > 
> > > > > I'm less fussed about the name, it would be nice if it wasn't
> > > > > in tpm.ko..
> > > > 
> > > > It's not, if you look.  The actual hashes are entirely static
> > > > inlines in the header file tpm_hash.h because it's used by both
> > > > the tpm code and the trusted keys code.
> > > 
> > > Oh, okay, that works for me. Maybe call it tcg hashes since they
> > > define the number space this is using and we can just ignore the
> > > poor name of the enum for now?
> > 
> > Just throw a proposal for the new enum name, and header that you
> > think it ought to be located.
> 
> Part of the problem is the TCG is schizophrenic over this as well.
> Their algorithm registry:
> 
> https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
> 
> does indeed have the values with a TCG_ instead of TPM_ prefix. 
> However, their TPM library definitions
> 
> https://www.trustedcomputinggroup.org/resources/documents/tpm-library-specification
> 
> In Part 2 Tables 8 and 9 has a subset of the values with a TPM_ prefix
> 
> My general though is that because we implement the library spec for the
> TPM, we should use the library style (TPM_ prefix) and for all things
> that have a TPM_ prefix we should handle them with tpm2_ prefixed
> functions.  We currently have no TCG_ prefixed defines in the kernel at
> all, but if we actually picked any up we could revisit this at that
> point.

Do we have *as of now* in the mainline anything using TCG algorithm
constants that isn't TPM?

I mean in principle s/TPM2/TCG/ is out of scope. I'm not against
that rename but if there is urge to do that, such change would
best to be as part of attestation driver patch set, and debated
there.

TPMKey policy won't set any roadblocks on doing that later on.

Br, Jarkko
