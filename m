Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021981;
	b=RLybBJfyzpeP1C2TepQIlWrFERM8JdMMShUMNixQVMiB1fRjFUqmQbNZOl5a0iAkS5i5
	 4mlPAtJ31wPK2ZKvAtmgtD9LLFCH+K4zuO+L27MTO7CblUuYtJx9DatGMQH+saZcm8Huh
	 YVLuDcKjCRgYfXEXlKYqEGnfPTv/9+PtpjuDkmOQybtkGyY31wOLElOramsoEmBaZKHGm
	 ckcfd9AqX903AW8uJt/O92fI+i25y5Q1f5TC3GJakpKukuOujGAZhOHt6gV7+d79pPqnG
	 zxFzYf1G5TOYImwf9FhCZtPQoZE9fJfz8TcF5Hkr8QV5DO2403FF0TW1b0grMXF29eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021981;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DF6LAo0CkAwqXl9r9XpvLKSgbK/U5DVRsX93gUsvc6M=;
	b=t6ofXmDnlxVB3X/nLKDHMZD1tjUTf3dfTaSq1SIkgxnxwQho9X4slZo+EzVoD8xlxYkF
	 Mbwr2memOg08dB0yKwsDrmMWOqypIAwtEXIZO3Gof7B9J65PNlSY4xjrVFX3fPjTCjil3
	 UqUH34PUOTrS7YNvH3MuTwrxeSn+f3JM9XIotm7KCq2rA72AtlwVM6STS2os0cIIEkLzA
	 GNyj7FfxNQmxIrx6/h9b8q8af0iL7kn3EqQimZh/9S2mhboipgk0Y2iZ/qFOHVOj1Gl0m
	 YM0xhseiPqsq1rlgdvv50yz6MGjDAG5TDnLccuhTmW7lqwPKBG15zJ2fTkG+y2dvUsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4S0HdX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D1850606A31A;
	Fri, 11 Dec 2026 20:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4S0HdX+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DCC091F01562;
	Fri, 11 Dec 2026 20:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021981;
	bh=DF6LAo0CkAwqXl9r9XpvLKSgbK/U5DVRsX93gUsvc6M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K4S0HdX+tlBjQxHdkGxyXK0ZI6tfuI1jX/8z0wABtpDg/alVz81yrhUqqRH16QxHa
	 RhdStnazh24Vib/C3sVlRrGzoBUd54xG/yJzZ/c0tGXiQymR7ffIaXyHLUKyUK7xrC
	 VYlyZCjZZ9fq/F0IflXX/6mwDuCg71/00wcE/J8j/eYuHwSIjdoPAIwTv2oWcR2Ifj
	 wzQ19FvhgGMbBnaED8i7IMMJM2xd3bzFebIz6a+MEgSUtZcH8AzYPmpk8BQYvn3k19
	 rr5qHLClFoHEIHxEltm25NaqwwJBqCoa19rfIhPD4fgWrMkKuZ9Gu88GaPyrKshh4P
	 c1Yy0xo+TD59Q==
Date: Fri, 11 Dec 2026 22:42:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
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
Message-ID: <axxgSiUbsQjiZsg5@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
 <20261211203945.GL2497031@ziepe.ca>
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
In-Reply-To: <20261211203945.GL2497031@ziepe.ca>

On Fri, Dec 11, 2026 at 04:39:45PM -0400, Jason Gunthorpe wrote:
> On Fri, Dec 11, 2026 at 03:37:25PM -0500, James Bottomley wrote:
> 
> > > > > There a couple places coming that need to use the TCG defined
> > > > > hash numbers for hashing, it would be nice if there was some way
> > > > > to not have it tied to tpm2??
> > > > 
> > > > Well the TCG defined hash numbers are the ones the TPM2 uses ... or
> > > > did you just want a more generic function prefix?  I mean it's
> > > > doable, but the algorithms all have a TPM2_ prefix as well ...
> > > 
> > > I'm less fussed about the name, it would be nice if it wasn't in
> > > tpm.ko..
> > 
> > It's not, if you look.  The actual hashes are entirely static inlines
> > in the header file tpm_hash.h because it's used by both the tpm code
> > and the trusted keys code.
> 
> Oh, okay, that works for me. Maybe call it tcg hashes since they
> define the number space this is using and we can just ignore the poor
> name of the enum for now?

Just throw a proposal for the new enum name, and header that you think
it ought to be located.

My strategy is to collect what people wish for this, then I do a best
effort solution to address everything, after that we'll see where we
are.

> 
> Jason

Br, Jarkko
