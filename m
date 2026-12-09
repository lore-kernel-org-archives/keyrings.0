Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796083;
	b=taZ5brzNfXirImVQPR8E7anZYgiqylMCaGvZ1noxiPLwgB0W0nvezb7P+VY+XIAH1jL/
	 zLwjymmIXj4dEM/ZDbgWBrShaZN/6wp2vPhQnN0qbXwMsH64fQpBrq5qA5Z4UcPzP/sM/
	 BJgnxeGAcrCUPTecBmup+t3xwpUTYWRlqcpG1wYaD2qFqz+9Z7MvJkeGKUxIN4kHlruc1
	 T223wPxP6Z5J76B0ZrlUlWo1qrEnBM7CCcBv+tVLxCnTwv2URNAZgMFW6zWJMTh8lJhpQ
	 MztWJ74Tay3mB7jlVswd/0UlWRW2ULtY1eSbMVZN5RHK0ziHegeEp+G90qOkLWUn2bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796083;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J23Us/RTWnPsvszGgNFWbdoqzx3/7QAbxZBLaGwhfb4=;
	b=tEfRziQX+KTfuGZJmCg9FLQIcWTmDsnRodncSXS7v0nHsqWRNqvH3gbeomVWUytxjdyG
	 gTYfN0Iq9F4JUDLn1j7SiROOmXHbvPog17aTU7dIZM7QTUa8zEzjvWYQxPTUDO4TQARmd
	 gNVP73syvIFrAqn1T1JZQRjumWGFBwGPmC6q5jOQ6KHXhmj3UsD4Tp0eUCkMAsE1jkyjj
	 f8PbCXTX4MR+tb9rXJVM62Swkae5vMASzF5w7z0TR4Q8vkn/8W/s5Tttic0lkzOsfigS8
	 xp5mclpCGPDf4qs3qyB5Oir1KIgr3FBlIhaVexHcp0/ViWvyLm1IyyDt2EUiFQ6p0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy7rq+Jv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B10C9606A686;
	Wed,  9 Dec 2026 06:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy7rq+Jv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C6BD11F00A04;
	Wed,  9 Dec 2026 06:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796083;
	bh=J23Us/RTWnPsvszGgNFWbdoqzx3/7QAbxZBLaGwhfb4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dy7rq+Jv3BxTJHt2jB4JVF+C+XSlcsEOwChKv5Y0CJZcPrAlWL9QX5Eh9I9i9X5ur
	 v2c/3/mdH2BBSWseJj6k+Pr3UrdN7KCm+SF/9t5zBWFmT+9P42YT3/8DePB7hiWu6c
	 N+P8/SJfNW2w97RsenRI1k1wqKziMaeRo6nIINBW6eBFqRlzBpWiT4n7jgX1kKMD/y
	 EWwQfDEIclrW4dbJBs/sHbpFQSNUm6qL7ITsW5oNCnpCyseEqHv0pBIBSAVqNGaN+n
	 ZsT/F81a1swMaB1wf3CUHGTjhnx4G/itR0zP8UNCV4Erx5UW3wt4rxdNZ7zQYERa3b
	 QOAU9o77ymabg==
Date: Wed, 9 Dec 2026 08:01:19 +0200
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
Message-ID: <axjur_YtFKOBCg4j@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <axhOQc0NIKVm4LEF@kernel.org>
 <c63f807675e92ee291b9b4eff7f47658b24db654.camel@HansenPartnership.com>
 <axjqrXDKLt1_wRo0@kernel.org>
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
In-Reply-To: <axjqrXDKLt1_wRo0@kernel.org>

On Wed, Dec 09, 2026 at 07:44:17AM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 08, 2026 at 11:20:24PM -0500, James Bottomley wrote:
> > On Tue, 2026-12-08 at 20:36 +0200, Jarkko Sakkinen wrote:
> > > On Tue, Dec 08, 2026 at 09:54:26AM -0500, James Bottomley wrote:
> > > > On Mon, 2026-12-07 at 18:35 +0200, Jarkko Sakkinen wrote:
> > > > > OVERVIEW
> > > > > ========
> > > > > 
> > > > > Seal data in userspace and load it into the kernel as a trusted
> > > > > key. The TPMKey blob carries the policy alongside the sealed
> > > > > object [1]. This lets the kernel open its own TPM session and
> > > > > unseal the data when the policy is satisfied. The plaintext stays
> > > > > in the trusted key.
> > > > > 
> > > > > By large all the implementation is derived using [2] as the
> > > > > reference implementation, and cross-checking with [1] in order
> > > > > make sure that all match.
> > > > 
> > > > It would have been nice to cover the history of this as well: Key
> > > > policy was actually part of the original ASN.1 key handling patch
> > > > back in 2019 (in a very rudimentary form) and the last policy
> > > > implementation patch was posted in 2024:
> > > > 
> > > > https://lore.kernel.org/linux-integrity/20240524130459.21510-1-James.Bottomley@HansenPartnership.com/
> > > 
> > > Hmm... Let's see.
> > > 
> > > The history of this patch set roots to James Prestwood's patch set
> > > and the TPMKey loader is based on tpm2-tpmkey and tpm2-policy-
> > > language. I used those as a known tested references because tppm2sh
> > > is the only tool I'm familiar and has the best spec coveerage. The
> > > head of the patch set was cut down from trusted asymmetric keys.
> > > 
> > > So I think, if I got his right (can be corrected):
> > > 
> > > 1. The previous work should be definitely listed.
> > > 2. The spec should be listed. It's the main reference.
> > 
> > Yes, that was this patch from 2020:
> > 
> 
> > https://lore.kernel.org/all/20200518172704.29608-1-prestwoj@gmail.com/
> 
> +1
> 
> > 
> > It didn't have any policy pieces per-se, but it did want the ASN.1
> > parser, which is currently embedded in trusted_tpm2 because it needed
> > to be usable by the crypto subsystem.  If the asymmetric TPM key in
> > crypto ever happens (a big if because there were crypto objections, but
> > on the other hand Matthew's hibernate image signing patch is a private
> > TPM key use within the kernel, so there are needs) it probably means
> > that both policy and parsing shoud be in separate files in
> > keys/trusted/ so they can easily be exposed or moved.
> 
> Yeah, they don't have enough provable weight I get that, and iwd alone
> is a way too thin. And after asymmetric keys review it came to mind that
> maybe kernel is better off overall constraining into symmetric trusted
> keys.
> 
> Let's improve instead pre-existing use of asymmetric keys
> 
> Outside of this series I'd favor removing TCG_TPM2_HMAC, and having
> a kernel command-line flag instead.
> 
> I'm open for kernel-command line flag patches (can boolean, a-comma
> selector, ...) ;-)
> 
> > 
> > > This was good question because it reminded me of one issue I could
> > > not solve in the Rust implementation, and since my implementation
> > > follows that, it also has a one knob difference.
> > > 
> > > For PolicyPCR and PolicyCounterTimer, openssl_tpm2_engine encodes
> > > commandPolicy in policy-hash order, while the draft says "TPM ordered
> > > command body".
> > 
> > You mean for the policy, the hash extension is CC||selection||PCRhash
> > but the actual TPM2_PolicyPCR command sequence is CC, [session],
> > PCRhash, selection?  Yes, that's an anomaly; usually for simple
> > commands the policy update follows the command body ordering; I don't
> > know why the TCG did it differently for this one. Did you want section
> > 4.1.2 to note there can be exceptions and the expectation is that the
> > ordering will be the sequence that's used to compute the policy hash,
> > so it doesn't have to be swapped?  Essentially for simple commands the
> > format is identical to Ken Goldman's policy maker format (which follows
> > the ordering used to create the hash, so it can be simply hashed to
> > produce the final policy value).
> 
> openssl_tpm2_engine makes sense. Just needed a checkmark on this. I'll
> update also tpm2sh accordingly.
> 
> I went through 2024 changes and majority of it is totally usable and there
> is not that much duplicate work  I'll at first stamp to each commit the
> Rust crates, your spec etc i.e., what applies now. After that I can
> assign them all consistently.
> 
> Not rushing with this... And yeah, who did what is of course first
> priority important, so those remarks are welcome :-) I'll fill them
> up with best effort at the time of v2 and they are due for change
> requests up until PR. 

It would be also great if we got explicit hmac management at call sites
"somehow" more streamlined. Nothing in particlar for this. Less would
good already.

Br, Jarkko
