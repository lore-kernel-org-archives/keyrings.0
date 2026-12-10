Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936211;
	b=Ss67i2meCv0qctDu/kx/6GOQp8DvDs1pa3hkrljg8SXFX+RP8c3l2k6aJIyl3d8TY3z6
	 S10Ckld5Ob6zNw+4ceGpB4gGvZwoBPe6JBngGhwE4Oabko9dDsLfB4kwY+MuKhUSBUkHB
	 sKqdwKEG8rYoMbauIIjnvLfz8j1GRzVjOxRW5SLpbD16rOFVR+0Fo3dghAOecawA3hTLC
	 RJkW0jWUKuSuM/5m63wmuJO8erTaCpErJvHOaSiwSb/QmFjJaAhBwXw7YM1C5jWh00htR
	 OP112HRPmSuURrzQzOpklbiH7XsF1SF3iPIDwKEJHcttLiYmGqK3vXyrkGbY3+JI2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936211;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1i0YjnocoWXRJgYM5v07UWjRj8Pk38iyD9baNyTj294=;
	b=h4lpzOJuHWPkLrlV5ziJjebRyRxibmbnsnUihCEKzYSaub1mlwRToxx4WcnWSq7h/l2i
	 tbcqGuuSOmnzp/ZjGtmziKU/5uX206RL/dIu/XP5nkBpapURxlkYIX3Ayqh/FuB9O+VP+
	 hKJSGP9SXRKaxZamkmt5T9aNZgNqdD0eKbzyBdI326A6cHv240Z0uC3lTf9NRlHz+tv3X
	 MbBqesraYpXcHKduzklwyE1f1B2azoBCisZQQvZDMDMGCXEO1o1X4wzuzsM1k+fjHTLxu
	 sDHlkiksKO8gfgrf52lforIN1qc73WnA9a1Sy+E2sAQKlr+WrdCVgbMa3UnlCtuu91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrBIEty+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 90D6E606A31A;
	Thu, 10 Dec 2026 20:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrBIEty+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9B7D11F0092B;
	Thu, 10 Dec 2026 20:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936211;
	bh=1i0YjnocoWXRJgYM5v07UWjRj8Pk38iyD9baNyTj294=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lrBIEty+b9699W88gHLmLcMgdyoOvSIWGxrWGAOGauagzOn3c6jgIcuvvbGm7QmeT
	 F9At9XEvGfbs7jgSUNm4Ub8KQoZXWe2kEUh0h3pUP1pcqVpbfS8YSvKEuCc7nKZdzW
	 0tNbPzHkj+K8v0v+e+pGX0jFlDvlHRA3icP/Ed16tFPbR1Zmb9PQcn3MOu2I8M6Dcz
	 8IBjbaxgSZA0vzpfv645sykwhNqe94oMKv+w4eeTsZ4cFNh89COGEymEQrXoVJSA+w
	 oYKhTjd8YFWZiUZ97eqOJyDVBGwuWC7rkNJPitL+V9b/q1qYKFV14THc/cIhhtlDEC
	 m3/gvfhZdFqZg==
Date: Thu, 10 Dec 2026 22:56:47 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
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
	James Bottomley <James.Bottomley@hansenpartnership.com>,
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
Message-ID: <axsSDzQ4B-dpXqIm@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <axsPuMCr1taQ_5Ga@kernel.org>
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
In-Reply-To: <axsPuMCr1taQ_5Ga@kernel.org>

On Thu, Dec 10, 2026 at 10:46:52PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 06:35:40PM +0200, Jarkko Sakkinen wrote:
> > OVERVIEW
> > ========
> > 
> > Seal data in userspace and load it into the kernel as a trusted key. The
> > TPMKey blob carries the policy alongside the sealed object [1]. This lets
> > the kernel open its own TPM session and unseal the data when the policy
> > is satisfied. The plaintext stays in the trusted key.
> > 
> > By large all the implementation is derived using [2] as the reference
> > implementation, and cross-checking with [1] in order make sure that
> > all match.
> > 
> > This not an RFC patch set because it completes an incomplete feature
> > i.e., there is no existential question on merging it.
> 
> There was numerous great remarks from James and Eric; and they will
> require a lot of unpurging. I have only one to add.
> 
> I think that if kernel ends up having an agreed way to load policy
> blobs, it would make sense at that point to do a small spec update,
> and errata entry that remarks this change.
> 
> I get that the spec and e.g. the software that James in maintaining
> is "out-of-sync" ATM because it is not kernel locked-in yet, making
> it not a spec bug per se but instead ambiguous decision that is yet
> to be made.

And also it looks to me that it makes sense to make the coverage of the
spec reasonably wide in the implementation because that will as a
side-effect help move James' spec forward; as it becomes more anchored.

I did not check if it is still just a draft, or is it already moving
forward in the process, but this makes at least making it official
standard more feasible.

And fast-forward from that, even if it turns out in production use
that "TPMKey 1.0" has some problems, having an anchored spec gives
opportunity to do "TPMKey 1.1", or a breaking "TPMKey 2.0", if
ever wanted.

I think this "no official spec" is the actual spec regression; i.e.
not the nitpicking part.

Br, Jarkko
