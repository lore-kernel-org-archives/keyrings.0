Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232287;
	b=cDG64D72dT53poRNMFqTgIxwBKekBF4nLRFI8+vCgyNkvYuMxQrOHLh8jhZIg1qcLBJH
	 PsblretgqksDBSZQ6yAB34ys3GcsAm8mbsZ5p36ndo2WJWyfUMCsMhKYlaIbF3Abs/K6Y
	 qugKchmYK4vtQCYZRIcSGo6CB++Use16LW8CGaBClA92mJvOPwt/hu3ZbL6HybRAuVbZt
	 Nulz1g1K3xRLLXLHd1oobqlGUIbDfsl4eO5TxRZkQ7esENTKm0fzbB8EkFdE9Ud7oOtk7
	 zFkZqRstab6GDQGHcHRUZKI7Mk5taWYW8JH2ep4n48occfRlRucfUs++aXQowpcvjxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2LxhpSON9mgSpT7tuqk3ZOolmhI49NZGk7OuVUHX+PE=;
	b=hjMtozXabO/rZSyIBCuYYds7WS96ObZfyDKiGA8vFHj3TC/315m46nUpMC/tO3D6zvtx
	 8ZEb9QW4ejoLcjFOoCMwpICaZNUAyBl8td7DNHGC4L/jj4/rjASuZ9UqovDOZX58qL3zS
	 l67LrB8vdhV/tAQaZgHYijcxciAPdJdpxQLGZa/c2gmuU3cRHxCDseUxWD7AL6FCHnskW
	 tuyXgQf/7blUV/9TUH2DwT81cuU5fyRe26k6ZMKoxHi6fda0n23fI504xhu5jfhkul9lp
	 Prxn2N4FB4RnemVde5hvY3Bh58xfhIRGS57CxtQc00WEnWYEf4MCy/xNcxMnw43sK3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7Yj5U9F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 81D1A606A32F;
	Mon, 14 Dec 2026 07:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7Yj5U9F
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9C7B81F01564;
	Mon, 14 Dec 2026 07:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232287;
	bh=2LxhpSON9mgSpT7tuqk3ZOolmhI49NZGk7OuVUHX+PE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c7Yj5U9FEUFC3n4RTULcyJz4BT34opNhSlnRnNluNnfVRm2vlxtJIGjwyk3ZEfDIT
	 4X1dREqTaRAat9EthQh0ZYZtjQd6+Vw/wDKlfqcRUh+iAiiJ1VZ/0J/iHWg5Wu5znL
	 5klZbHzYYfxritA8E8978g/sFnH5gNXtSDe3JZgbujhu1E7Pqf+UL+0uKkQ39HC1BB
	 sAflfuGqnfMcoFY8q/uLB6X1yPm9BvMlzXFi2E8mFs90Ny0xdQX8LFo0EZX8r7Dbn8
	 B7OPvMOTU2SF7p9VEm9GaXePNOhULpSRPaXlEVqB53XAwvaMb0S35Pbzro7WgzqOJG
	 W0m3zBVs89ibg==
Date: Mon, 14 Dec 2026 09:09:38 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v2 00/32] KEYS: trusted: Embedded TPMKey policy
Message-ID: <ax-WMlhsgrE3wOtc@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <ax9cR6WILgsqPPAD@kernel.org>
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
In-Reply-To: <ax9cR6WILgsqPPAD@kernel.org>

On Mon, Dec 14, 2026 at 05:02:35AM +0200, Jarkko Sakkinen wrote:
> This all inherits from tpm2-protocol Rust crate and tpm2sh cli.
> 
> I did the user space first in order to test the reliability of the
> algorithms, and let it mature for some time, and get some real-world 3rd
> party use.
> 
> Doing the kernel implementation was really just following the known good
> patterns then.
> 
> I think low amount of Sashiko (trivial) issues reflects that this was
> a good path despite expansion.

When I did tpm2sh, I decided not to go over the top with Rust
dependencies because I see crates.io overall a broken distribution
mechanism:

	$ ldd /home/jarkko/.cargo/bin/tpm2sh
		linux-vdso.so.1 (0x00007fba0da29000)
		libssl.so.3 => /lib/x86_64-linux-gnu/libssl.so.3 (0x00007fba0d8d8000)
		libcrypto.so.3 => /lib/x86_64-linux-gnu/libcrypto.so.3 (0x00007fba0cfc2000)
		libgcc_s.so.1 => /lib/x86_64-linux-gnu/libgcc_s.so.1 (0x00007fba0d8ab000)
		libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007fba0ced2000)
		libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007fba0ccde000)
		/lib64/ld-linux-x86-64.so.2 (0x00007fba0da2b000)
		libz.so.1 => /lib/x86_64-linux-gnu/libz.so.1 (0x00007fba0d889000)
		libzstd.so.1 => /lib/x86_64-linux-gnu/libzstd.so.1 (0x00007fba0cc14000)

This mitigates crypto related supply chain attacks from crates.io,
and allows to switch the provider at the DSO level:

1. No Rust crates are used for random number generation or cryptography.
2. Instead, all roads lead to libcrypto and libssl.

Minimizing 3rd party crate dependencies can be seen e.g., in
tpm2-protocol, which has total zero dependencies (and its test suite
compiles from a makefile using only rustc). Others have some but only
very established ones (such as clap).

And continuous goals are tracking this situation and keeping the
remaing crate dependencies up to date.

Br, Jarkko
