Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125006;
	b=aI9x1+VeDvyiYe+h7Cn3WB7NoHrAbGSjHLp0aAHHOGV4MIhvYN8kR76a5GOJM6HpAS0y
	 iSf6h0dClvNaA0pQ2ovuE7hEL5IHzfjZRdDCSSLOdlnpuEMS4FC1ELMeM5QcQB93qaLGt
	 M/465XbUuWF7eAyBZUkh67sSybnUvNdv9U4GLaQxyXJhOfc1q2nqmsx/J3w3nR7gVbbzp
	 Zc7DY2gL39kG9oE3/zk1DqJCXfffqOpqpWY3IAxHVV+Kkz41+gFSOuLClnOc5NmPjzrke
	 +nP4d9If4/EoDXNHK0nqOTn082XqxWGuiZ5iKoWmjZIO1tSfvvH49NhZZJQstzAn1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wx1gQASJpKauCWUe1hgANY2gRpjbpnH+BTCxvzSazh4=;
	b=x4U36KglyZ9N5te12Uz8gGRjpPuKzdso7s85TYKERYPb/mVMJM4J4aESJRymCTMehh99
	 T9jZMOf2RI25OJZiwjYaeGdkXyFsTjm2/JU2pS4aZl5kLSrxU3lDuyriN0FB8n0oE1lKO
	 efRaZ2IbyDkFG7L/T7MNsvnZ5oEd11XmnQdpTQD9+S44zU1AsFagj84dYjFyFaS+sHcIU
	 NsC31bLQbp3VLrQZ59qfdzXXkPQUZUolG/iVU50rcA0X920IJMkM29gIeTSnKzqPQ9Z7D
	 FOVfYVsoZM7PcO7vHDHhKmYDJfzwpyvhySeneHPA7FFLkNJULOSRZeIGhYwItur8weg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoAs+24z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0C3DE606A31A;
	Sun, 13 Dec 2026 01:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoAs+24z
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5D7871F00936;
	Sun, 13 Dec 2026 01:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797125005;
	bh=Wx1gQASJpKauCWUe1hgANY2gRpjbpnH+BTCxvzSazh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DoAs+24zBib5cMwE5ZhdNv29pUc5C0bM5SZFfp/cynfxYljkM0Katl5aKqZ5T0uMM
	 pwg1mcYB2Gii5aGhROA6o8UNI4BmXK4JjrZG6v0X1apfQiJBlsnK9vRIO7BPUpFM64
	 iOgvFPeJvqiEcTz/epRgg2Lxa1MW6CbaLBI38zjFyHqnrjsGUzYmQD/Lwu16y9IiiV
	 30cSbLUR9qslN8rXmL8iBH7Zr4GQTmuwCxXrNm/2su7fjAvTtupsUa5T8QUb625BVn
	 QB+BCBPPdqPoEtU/SkyneZXx85krWF2jjL9V1kDHX+bHOjfmpCRxAbKhHVn251/7w7
	 +lUmObk3UKTlA==
Date: Sun, 13 Dec 2026 03:20:44 +0200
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
Message-ID: <ax3y7DR1uKRtNzUy@kernel.org>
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

I'll put along the lines this type of example to the next cover letter,
as it encompasses this pretty well:

	tpm2sh seal 40000001 sha256 -I recovery.key --policy 'pcr(sha256:7,11,15)' -O recovery.pem
	id=$(tpm2sh load --kernel recovery -I recovery.pem 40000001)
	keyctl describe "$id"
	keyctl unlink "$id" @u

Br, Jarkko
