Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449914;
	b=l+DviJvMV0IeiAxGBLWp8QxJScOZSo4/jlHpeYBaLgpJIfiu0Mq2fKC/u0tU6FuVA7wE
	 /Jsvrp4n7B7k46vHZ8VDt+RpysVdw/NrlaewGuTtL310bWaPoOFimVhnIbZwZW6J8oKVs
	 FsgrcI8dH2Qaotn20FJcYLMecxh8W+EU4GcHoEAiV1U9de80CpBVfgrt75/EkvVcAmqpx
	 viUTflwkDQ5i2BVIDjIfJnISCj0ImOUe8hCTTs0VaqmccIyDYqc4oSz6syxGaiQwVyeii
	 tE0WpsQljgCwsFZLNfqcQgLDLguya0yyaSoRfC7UmtKNBKF2xWaFtB1qROcQ6V3OAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449914;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fSzPX2/tF0580BEODj+PuYJlioXVAfs6+JGAVIXVhEw=;
	b=J7UfHvpwIwmMu/fByduFLEOfNMCPQPhSkF387O19WMFZljdqHOCZ8rODBuE0asTafZhl
	 lzod0NXVvK+tGFrKxpemu72AK/ld1AapF73rx5xPZSKIpXiZQ0fa+FRgnYbI9WnPGRKjg
	 B2RgBD0utm5xOYUYU2Mijt2Dss5kGa3N59+CnCwRRYcq1zXBrNhfVnvnnsv2qMKXO6m0P
	 xoAgyHfPRgjCtGZ4LSGA1xPxfLaYKhELVdVd94tWjaIwlqFgzpjHfTyzb9qA/Lf05T4sT
	 nGtI7Q8W22bvUlp+3KIL0iKR7GjHPlTJo/4zabImjynV42bNk40ruQtp9YMHwEL2O1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jontTx0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 94DB8606A32C;
	Wed, 16 Dec 2026 19:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jontTx0o
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DBD801F01565;
	Wed, 16 Dec 2026 19:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449914;
	bh=fSzPX2/tF0580BEODj+PuYJlioXVAfs6+JGAVIXVhEw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jontTx0oc6FjJTCCd/fJGB4BC692y9J4FdSGnH1H0jwesa8w7FhlKMyTDx+3AXjlb
	 d4JYfVvkqrDZrc9ms35B1gaM2MP7qFLDGQfbdXfOApzLRgMuPkRsrfwesrjId0gXUc
	 wel+2hPCySYm/nMQSUeYiwllp7e6r178ykXMJf1wXPK3fpRC+gtKAVNFEL0InrB1yN
	 4n52q5Z+AV2Q1RlOYXS6hXLvmuuGNv4I0pbj9b2kxK9IT5Evyd6RqY9mdoHgLqZ+y/
	 AaWMz1no9Evsz4sOTxG/k1sjQ0MWRT8TV/C2S2Hb8ayzQ1CtImv1paSyAhD65xU+zS
	 bVg7+pW73OsSw==
Date: Wed, 16 Dec 2026 21:38:30 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
Message-ID: <ayLotkoKqplCNUgI@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
 <ayLjJVweTf-SlMY5@kernel.org>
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
In-Reply-To: <ayLjJVweTf-SlMY5@kernel.org>

On Wed, Dec 16, 2026 at 09:14:49PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
> > 
> > 
> > On 12/16/26 13:46, Jarkko Sakkinen wrote:
> > > I think it would make sense to support provisioning a dhchap key from an
> > > encrypted key backed by a TPM trusted key.
> > 
> > Some background on where the keys come from today. nvme-cli has a
> > daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
> > them from a KMS (over KMIP) or from systemd credentials. A systemd
> > credential can be bound to the TPM, including a PCR policy.
> > 
> > The plaintext is in user space for a short time in both cases. With your
> > proposal, nvme-keysd could load an encrypted blob instead, and only the
> > kernel would see the plaintext. That would help for locally stored keys.
> > With a KMS, the secret arrives in user space anyway.
> > 
> > I think this can be a follow-up: another way to create a dhchap key,
> > while the NVMe code still finds the key by its serial. Hannes, do you
> > agree?
> 
> Thanks for very thoughtful response. The amount of work I request
> is the amount of making it possible to extend the feature later;
> or not doing anything that would block that path.
> 
> Keep in mind that I've not done a detailed look at your code, so
> this a non-factual concern in that sense :-) I'll do this part
> too later on.

With dm-crypt, trusted keys is the direction where we are at my work we
are considering shifting the school laptop org-provisioning process
(only provisioned laptops get to the cloud).  It's just so flexible at
initramfs when you can pass on a serial gotten from payload.pem to
dm-crypt, and after that just drain the trusted key out, and let the
boot process continue forward.

I.e., while you can throttle your way out with e.g., /dev/tpmrm0,
it's also management/flexibility update for all of this (which
often tends to translate into better security overall).

Br, Jarkko
