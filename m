Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234672;
	b=aCix3VEJF0HzUQpoyMKYjVCWnNcMWxs+zGzVgOdJtfAmmuEMUXT2c/7kTy/Gck8ylQUl
	 9sbHFE18ataXFZBqAJdyB2vdVlepk36Ud8/nV5yvVwPJL52jiEBK2hDHJIco0a4dax2UH
	 i2VEj67ysmk2MpbXcfpC3IcxO5tKq5tnK10p4aM0XlZ/7Et/fzV5l5hin+vZuudtvxSB+
	 HTq6EW/OF1aTQsbK02lIMeXbokFf1AumW7L1Jpui5P065qITlDI/X4Oy+r/j9TVECrii9
	 Bn8vezJY2KrCIhrmqFGaUsq9CJpTXftgrncw39vShudITw4qGznn2kA05vZRJPjBFVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+LP/66Ev7MhJD8QgekvXRCAcBPL19hul4SuCA/3hMTc=;
	b=lZl3UP4Z9N804nzCRbuXJ+9/wfBgTCMv6D97xzNMhrcsYqgP3O8VnpMGPDH2EGwxtfm7
	 4ond5OiA2AUjhEHh6OtVZrHKyYGpGG3AVMERlq+qMONZPiCuvbdfPlVrWenF8rp5DkM3n
	 eEERuSbUGuRjl2ZHFWNnrosQyRlEMi8FkhZFX2fbmo244RcUzD+KQHXj8jwO0JW3DzBYl
	 a4auqvEz4i5x21CQKpQUO98pvUaVWsPAhwWM43gclCqTilamf+QbfvWnPSysvDIAyUtoJ
	 wXdGk/WIZifzUpaZmL8G7ySbNvhS6oNMP1yEk44Y+bKwhXpS5+fjD2Evf+LEYXg07rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxeKb9hl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 44FED606A329;
	Mon, 14 Dec 2026 07:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxeKb9hl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4E2E71F01563;
	Mon, 14 Dec 2026 07:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234671;
	bh=+LP/66Ev7MhJD8QgekvXRCAcBPL19hul4SuCA/3hMTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YxeKb9hlzTKElz45zQQ0C2jx8aAYREOytHgbjs+Y7drXdqrMRCl/Axn28AurPOY6P
	 8y8VvjkzYf/MTmER3ePCoul2QbavD5cuaZq9axFddrpwoQmNt7UXr5vLq1wMWp1qQv
	 68W4O0P5Poktk2OQFTL7likFCNzFwrWATBXbpvSAPa1QmyW42tO0tTbn2thXlpPreI
	 Cu90XLa1Mgb3H5+dGgPCe2NhGTtoHP/WRMIPUEI5GOlc+uapQQoBk3Ym5Vtfx/MoS8
	 az4hrb7+WceinKfXTPJShfKXc9N7V6XOfy59YIy1bIdZQXefBlx0WduwJHoMwAjZa2
	 S14uWT8PnHOSw==
Date: Mon, 14 Dec 2026 09:49:23 +0200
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
Message-ID: <ax-fg0BtSen199wR@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <ax9cR6WILgsqPPAD@kernel.org>
 <ax-WMlhsgrE3wOtc@kernel.org>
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
In-Reply-To: <ax-WMlhsgrE3wOtc@kernel.org>

On Mon, Dec 14, 2026 at 09:09:42AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 14, 2026 at 05:02:35AM +0200, Jarkko Sakkinen wrote:
> > This all inherits from tpm2-protocol Rust crate and tpm2sh cli.
> > 
> > I did the user space first in order to test the reliability of the
> > algorithms, and let it mature for some time, and get some real-world 3rd
> > party use.
> > 
> > Doing the kernel implementation was really just following the known good
> > patterns then.
> > 
> > I think low amount of Sashiko (trivial) issues reflects that this was
> > a good path despite expansion.
> 
> When I did tpm2sh, I decided not to go over the top with Rust
> dependencies because I see crates.io overall a broken distribution
> mechanism:
> 
> 	$ ldd /home/jarkko/.cargo/bin/tpm2sh
> 		linux-vdso.so.1 (0x00007fba0da29000)
> 		libssl.so.3 => /lib/x86_64-linux-gnu/libssl.so.3 (0x00007fba0d8d8000)
> 		libcrypto.so.3 => /lib/x86_64-linux-gnu/libcrypto.so.3 (0x00007fba0cfc2000)
> 		libgcc_s.so.1 => /lib/x86_64-linux-gnu/libgcc_s.so.1 (0x00007fba0d8ab000)
> 		libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007fba0ced2000)
> 		libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007fba0ccde000)
> 		/lib64/ld-linux-x86-64.so.2 (0x00007fba0da2b000)
> 		libz.so.1 => /lib/x86_64-linux-gnu/libz.so.1 (0x00007fba0d889000)
> 		libzstd.so.1 => /lib/x86_64-linux-gnu/libzstd.so.1 (0x00007fba0cc14000)
> 
> This mitigates crypto related supply chain attacks from crates.io,
> and allows to switch the provider at the DSO level:
> 
> 1. No Rust crates are used for random number generation or cryptography.
> 2. Instead, all roads lead to libcrypto and libssl.
> 
> Minimizing 3rd party crate dependencies can be seen e.g., in
> tpm2-protocol, which has total zero dependencies (and its test suite
> compiles from a makefile using only rustc). Others have some but only
> very established ones (such as clap).
> 
> And continuous goals are tracking this situation and keeping the
> remaing crate dependencies up to date.

The license is now relaxed for the sake of initramfs-compatibility:

    commit 20305edce2e9350c777bbe38ac756b70692ea008 (HEAD -> main)
    Author: Jarkko Sakkinen <jarkko.sakkinen@iki.fi>
    Date:   Mon Dec 14 09:42:47 2026 +0200

    sh: Relicense under GPL-2.0-or-later

    tpm2sh is meant to run in the initramfs, where it loads TPMKey files
    into the kernel as trusted keys. GPL-3.0-or-later makes it harder to
    ship in initramfs images than the GPLv2 userspace tools beside it, as
    GPLv3 adds installation requirements for signed boot images. Several
    SPDX tags also use the invalid identifier GPL-3-0-or-later.

    Relicense tpm2sh under GPL-2.0-or-later. The copyright holders are
    Jarkko Sakkinen and Opinsys Oy, and Opinsys Oy has granted permission
    to relicense its contributions under GPL-2.0-or-later. Replace the
    license text with GPLv2 and update the SPDX tags, Cargo metadata,
    READMEs and the manual page.

    Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@iki.fi>
    Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm2sh v1.3.1 will have this. Great that this came to mind before it
is too late to change.

Other tpm2-* crates are dual MIT/Apache licensed.

Br, Jarkko
