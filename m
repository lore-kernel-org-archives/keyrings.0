Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937214;
	b=5Y1gpelbUpoEp9Fo4pcC3+MW2f9d+KvsB3m/GRtWnfp9ivh0Q/nwa855MnN2lIxQfnUS
	 Hu16MCPsLvlWZUfT6OZaVOA3sjRDKWdiPUVndG+0dwgsw0J8aEBHW2TW+bUiXDhTztaGQ
	 FEjev2U3+2298CjHOSN7dRSrB0KPgJ/Pk+qD3GRNrzAiwuheAMFLi1M27k/4jB3s7/hMr
	 zjv0x8pcTPkFhj1OkYPBwM5jZGSs0WvYK0P9HwrpLQJ0aAXaKoXhU/ZOXxzLlt8jIqfMf
	 SvKTYNwdnsvDX5e5v7w5FIpaC/tFpZbq0dfzs+3mYDj/iwsiUqYmfjASf2T9rH9S5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937214;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U7hUubkb+Isq4apwtH2pghpCqcOVkwW8O7fcgS995gY=;
	b=bvzqCg2St7CrggwWJLjgn3dRgJZ+C6OKzeWDRw9pCTV/7HXXneEZvI3ZrTOjqBTMFgGy
	 41sta/G+V5jwMDmaN3yTWJAkblZIZC6cWFK2MLVSmZF1cnmteFxFw7UnCuDCPmuzfLRDE
	 fIZXBzJqwfnSb4RJ6c7clYro5RzPbSnQQAj6Eh0N7WO0q+TF2ilxSHz6GgpMgZX5LVDxZ
	 79N+aXhW1TBUrpEIwF2gettRdw2GJXTCOsjtXEDWdHAoHk6cfwEWqtG7mrRHox/D8+agG
	 YEpVZGirSUNXbcJk2m315gYPk7qEgyoiqAvgmOcppPtmNPjHC9FCcZjfWZ9WkO6yWsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lMAHYhp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 20C3A606A31A;
	Thu, 10 Dec 2026 21:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMAHYhp/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 68BDA1F0092B;
	Thu, 10 Dec 2026 21:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937214;
	bh=U7hUubkb+Isq4apwtH2pghpCqcOVkwW8O7fcgS995gY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMAHYhp/0szzjSKJizRXjEFVdlCxa/JOQivVofWZ2ZokCalgic7qtUPLiizlRtwdR
	 P+BOF+38h/ilo8n5GzSgyXVujfEjRfBtiO5DmIXl0sNam1Cm+5kpjCYTCu+CU+V4ks
	 YphBzCnu2l8ZGaw/4IGi2EyuX5a/99lh31zKX5z8Vddk9mm/ae9Wf8fzvsaNOrAYeJ
	 FeJy9cFu7KjWA03ES2bsPZsPuAUc2fZwTrIzNT+DTrQR498G2g6K7SOodu8mv2zYYL
	 LU4wzhuTRFUqbBq44xIvHJWFBn7R4wkLUjnnX+pPbJZrvjmZTgAHAV7n/sQC5AnqJW
	 Z1S2BqW8fXdBQ==
Date: Thu, 10 Dec 2026 23:13:30 +0200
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
Message-ID: <axsV-kT6Ggosm0H8@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <axsPuMCr1taQ_5Ga@kernel.org>
 <axsSDzQ4B-dpXqIm@kernel.org>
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
In-Reply-To: <axsSDzQ4B-dpXqIm@kernel.org>

On Thu, Dec 10, 2026 at 10:56:51PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 10:46:52PM +0200, Jarkko Sakkinen wrote:
> > On Mon, Dec 07, 2026 at 06:35:40PM +0200, Jarkko Sakkinen wrote:
> > > OVERVIEW
> > > ========
> > > 
> > > Seal data in userspace and load it into the kernel as a trusted key. The
> > > TPMKey blob carries the policy alongside the sealed object [1]. This lets
> > > the kernel open its own TPM session and unseal the data when the policy
> > > is satisfied. The plaintext stays in the trusted key.
> > > 
> > > By large all the implementation is derived using [2] as the reference
> > > implementation, and cross-checking with [1] in order make sure that
> > > all match.
> > > 
> > > This not an RFC patch set because it completes an incomplete feature
> > > i.e., there is no existential question on merging it.
> > 
> > There was numerous great remarks from James and Eric; and they will
> > require a lot of unpurging. I have only one to add.
> > 
> > I think that if kernel ends up having an agreed way to load policy
> > blobs, it would make sense at that point to do a small spec update,
> > and errata entry that remarks this change.
> > 
> > I get that the spec and e.g. the software that James in maintaining
> > is "out-of-sync" ATM because it is not kernel locked-in yet, making
> > it not a spec bug per se but instead ambiguous decision that is yet
> > to be made.
> 
> And also it looks to me that it makes sense to make the coverage of the
> spec reasonably wide in the implementation because that will as a
> side-effect help move James' spec forward; as it becomes more anchored.
> 
> I did not check if it is still just a draft, or is it already moving
> forward in the process, but this makes at least making it official
> standard more feasible.
> 
> And fast-forward from that, even if it turns out in production use
> that "TPMKey 1.0" has some problems, having an anchored spec gives
> opportunity to do "TPMKey 1.1", or a breaking "TPMKey 2.0", if
> ever wanted.
> 
> I think this "no official spec" is the actual spec regression; i.e.
> not the nitpicking part.

An alternative possible way to present policy in a blob could be
perhaps taken from executables. It's very unconsidered and untested
approach but if only for the sake of reflection, I'm interested
what you think.

A hypothetical executable derived option (ELF, PE/COFF, ...):

- Have a singular blob with the full policy command sequence
  with relocation entries where needed.
- Have a few different relocation types.
- Have a relocation table offsetting to the blob.

A loader would read the blob and prepare the command for
trasnmit with a relocation pass.

Br, Jarkko
