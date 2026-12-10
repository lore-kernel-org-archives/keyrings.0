Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935611;
	b=VCYGA6Cs6puorL4SZx0Ipoo9AgiRVgyIrj9OLVTrW2qz2ae5aRHIXC/pwLIElLGpmTeB
	 ARLur7fQ3cFeN216i9C6cLNvhOlTmyd1Mwq9MjCGIB1mgjx45FzhqbA3GHCa8fHLUU123
	 k55dlESXrPQPekFSdBwwxBqYHieBWI96Mh/ps6XJlhcW6RestEBGe23+MfrEXM7zU2OIN
	 GtVETWsrGmHA/7560oPbaJLKXJnV4AFUI5Gz9ahtbsyf5ZXgsxYJl4oAxdkE3Nud+Rgu7
	 /ByLAZgqhQB498/R1TksvUeHGlQ2QwtEbI2GdBOlempq7Y4SCr8w2jPQ+G1Pa/jzKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935611;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TU8Dxjx41zMIwtskCgz1cJcS+0F+3TPCLdtvT2+jqfY=;
	b=z3Jyz5LP7RxRlIyd3VZ1I3TLeUAiko1oq0CI73z8mrbTLDm62c0y3wBvL6PY2V1Fyv+d
	 Ha49GFxUP5mf1hldnYfUssxaFupaEyoE7v9f+9cqbnhM4PKiASZ261U7TJHFLlXcgqE7o
	 GfazCzg03JAmBseY3tUpxaQVHd4RILCef3OfG38PQ+LuB2+EPnKFOVHo4jZtdOZDmBMO0
	 viLDbQIAWQoutn8Pli9uxE8NVQuFWLSk9YSws0xgmUQ8UtWcmOrQPsUB8jluDCpxUdScg
	 2DLsIn7Gof8X+MbCipFAcnrqtv2PKt1Ki36aemFto+rNqr3oDvROzSoVMKq29e62rAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ol/0bTYP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D9584606A334;
	Thu, 10 Dec 2026 20:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ol/0bTYP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 38E2E1F00A07;
	Thu, 10 Dec 2026 20:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935611;
	bh=TU8Dxjx41zMIwtskCgz1cJcS+0F+3TPCLdtvT2+jqfY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ol/0bTYP9+r0ilXcl/zpVmcgt/4GUpOnETqTIOGsCv7NFr4hiOPnRh+7BX0C6lgPQ
	 Vwqzl8ysZ6blqIJIczuL1q1CpwJ9mayk0dxZ/RBiVXS2LW0C1WBn6HDeT/c2ftlMoa
	 s0esd+u9/Kwf9ZZwRwxLsTmEKVBUR6XTZGtykAu2+q020mvNCNvRgFaZiWkb+WlltQ
	 DkCCXDrC3IipksmtJOJi6x2kALrIcljM+uS4RaJFHv7+zCvXXo9S3DlvLuandty3NV
	 fYKaYnw7u6U1zeQLWwWE6Z5IEtxbfSTCr5dgvK8j+Unj82gf9xowXyzAA4SP8w2vS7
	 0kNTM3R8MHSgw==
Date: Thu, 10 Dec 2026 22:46:48 +0200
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
Message-ID: <axsPuMCr1taQ_5Ga@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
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
In-Reply-To: <20261207163555.1045690-1-jarkko@kernel.org>

On Mon, Dec 07, 2026 at 06:35:40PM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> Seal data in userspace and load it into the kernel as a trusted key. The
> TPMKey blob carries the policy alongside the sealed object [1]. This lets
> the kernel open its own TPM session and unseal the data when the policy
> is satisfied. The plaintext stays in the trusted key.
> 
> By large all the implementation is derived using [2] as the reference
> implementation, and cross-checking with [1] in order make sure that
> all match.
> 
> This not an RFC patch set because it completes an incomplete feature
> i.e., there is no existential question on merging it.

There was numerous great remarks from James and Eric; and they will
require a lot of unpurging. I have only one to add.

I think that if kernel ends up having an agreed way to load policy
blobs, it would make sense at that point to do a small spec update,
and errata entry that remarks this change.

I get that the spec and e.g. the software that James in maintaining
is "out-of-sync" ATM because it is not kernel locked-in yet, making
it not a spec bug per se but instead ambiguous decision that is yet
to be made.

Br, Jarkko
