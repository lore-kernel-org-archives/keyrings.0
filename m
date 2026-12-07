Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679119;
	b=C3BAcF3fMZGruX/MTsT1DQwH9vryX6rxRC8xelX++5X/+Gm9IfZAKD5hvyrMOWKQyDsd
	 rDC/PLyj/pR9L19ltM0V6YXZ9zkqeFft5r8QqT/UPl2gu1+uLNEONOmfk/DYOVX9QmnRD
	 RbkPhxsLqb3fWC7VCDuQtDKtFvwEj636o/YGumTSWZV1pWmKkpZmpjdjB8WBUvw4TLe+e
	 7aEpPyg6DxgOX0y95WH3dG1hG2aPW7HBgfbtRIhmgz8oq0u6RsSFrdLdGgIh8DW7ASIAq
	 BRd9ElPRCJGzExfjVvpb37499KT5BPFUJpahtgwUDGoO4vIrkNKSl9QfSEdpAz3MNVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ftQYQvT4cHp1mWkHpanfhI8+J8posV0eWyFTI6QLSFY=;
	b=ZPfHCHYrsmZLdLFBPDpjoswscbHvUpTgKPfma5wait+DlPFxuTbH79QJMH0x5MJrrT5Q
	 whBIABo7ar3/ePlbHrKcFaMcEZhkFCN1OW51OkDT31RJhMq51/e83MbzVTMqmmj67qEQg
	 IjCheLuRKK3DwchgdIPZ8EhfSwsMfSOeVOJSDcam0OD9p68VCG9ghIghuIWC0U4mwQ7PU
	 iquBOBquT0ITOu1VlHXtF2ccNekbF+j2zPyWzML5dtNrC3wOApNddCf40ZqHyYf9ZsCk0
	 GCb9udjRGCnV7eRnYo2D3pZWCsxnW6MhaeLEv6lP2U1SitwRCRnn0ENt1ijDfPH88pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bOJw/kqM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BC942606A31C;
	Mon,  7 Dec 2026 21:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOJw/kqM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BA2F11F00A04;
	Mon,  7 Dec 2026 21:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679119;
	bh=ftQYQvT4cHp1mWkHpanfhI8+J8posV0eWyFTI6QLSFY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bOJw/kqMNlH5i1c2s3bPU0zrtw9XHPVX5LGvfRuxV18f4aKTNDL+hPpYQa6AsSxu9
	 ytZT1yT1TTDjFQ7JAIa114EYRnKERPBXr2T3ybRIsUTXwKgDOpjnokOyxWpaQ8oLJh
	 zwTjKxGi3g/X0BuFTJKgb+mjRxx0mWAOgiCs4HSD3TD4BHjoMC0QfJGk25DfQCk0mJ
	 Yn2VjM0ZJ61EsGG8xn70chDVNa/tyc6NTq9ctztk3oEzro4eJEDedKVelWKh4icq3N
	 AHVgXBDtPovDIS1O0mqNJukKByjy5J/nkwxTGgULeZ3CAuL22Rx5U0t94lBcoz3Bh9
	 H7XJaIMItPEgQ==
Date: Mon, 7 Dec 2026 23:31:55 +0200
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
Message-ID: <axcly5HZkwNfrfYJ@kernel.org>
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
> tpm2sh load is yet to be updated to support trusted keys with policies
> but this how that would look like:
> 
>      data=000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f
>      tpm2sh seal 81000042 sha256 --data "$data" --policy 'pcr(sha256:7)' \
>             -O pcr.pem
>      tpm2sh load --kernel pcr-key -I pcr.pem 81000042

This is now supported in tpm2sh v1.2.7 that I just released.

tpm2sh allows to specify more complex expressions too for policies, such
as 'pcr(sha256:7) or pcr(sha256:5)', and that is the logical next step
where to head the kernel feature in v2.

It was not possible to implement TPM2_PolicyOr for the first iteration,
as tpm2sh load --kernel was not yet capable for end-to-end testing,
and other reasonable user space tools do not exist.

Br, Jarkko
