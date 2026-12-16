Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448489;
	b=r+r1FIxNxLh3yQk/fRSEnsrsMOr75+m2cGxnT0TeE8i4NQhcVi2rZ+4r4e7NWOnUXq8h
	 UFZ+9CDv9TrRXdkzKgrMuaBT9akn5tNG7Tb9X1Jy09UCApvts7xI94VYcJ9A98trF6Lxi
	 2DY2NhmgTo1tfkzR8a4g9UVndDbMcUbC7VdTCZJn0WTlNbnp1hlvxPve7XGAHDk43n0VI
	 u6u8Bs2P8An3YJZAlXU9C4nkYzVERfGX36R7mfJs08Zaz+duWxa08bHqoIy3E/X/jnZnh
	 nEB1Nd7P1QZVa+I8fh+9tJpk3xCJee6g6Q9tOzM9/dB1P2w81PNUkHLCBX/KUt+gH5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C00W4tyJV7p9CVrLaGI6zpy9RFB60V6TQIBMYo60Gqg=;
	b=RwE5ziAfomvSILkNowrrdSXPvSqHt3P63frIj26dyXfuNRsHROwcLZ8hhbdMgTWa85+N
	 7C/du19KjNdhhqx45h3Du6fgU2pZtLKcTozPzhZCiy6+NfDpY5Lp20nxny32s6tSUcxOf
	 3yHZwK60dWMpvBRIg73BfwtBQGz4GWZaQ1Rrw7mucStuEgHOkxdpiu9D4RrPGvwZxM6bN
	 Yi9FTTFW84ZanvJtbok3ykd0rmxAepEfmtAPtTcN5nw0ATEo6utjnn7+Tt5NIzt0NymG3
	 vvaWP1poYT9oRJxbyXF5S0tm+qG/rSQqkR6EbcKfJ5Ij4akOYKtKB2AnpcVnwT/JykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2NUgndK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EAABC606A320;
	Wed, 16 Dec 2026 19:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2NUgndK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 436A31F00936;
	Wed, 16 Dec 2026 19:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448488;
	bh=C00W4tyJV7p9CVrLaGI6zpy9RFB60V6TQIBMYo60Gqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h2NUgndKPUYnVFKX2e1OQWmSuxt10OBOj/1VqMOatu4/Aoa9mwYlvV+6tJ44JWDMM
	 RLbz431Iv++AQqYal6HfAYQQvEUeutqNIYMS9DCHshWWQSEcS1XkocIhUNDErRg5BH
	 dw8T+FGaC0gZFxtYL8Sx1KG5kDsISFAtxODI6Oi/meEf9EHEFzkQkGPSwTGx4E+SX1
	 JvweHp6YrAnGH3MzmXvhUp5AUkpmJLTJnacmjkzpD8Brcki8xvd4pU/HKTuM26LpW3
	 ntGaxCpu/20XWDIiYRvYQ3LkP9gTAOOet4w4jNYQSURxfDrRHe6IGHLw/g9Uxsfm+r
	 36bvKVQAt3jeQ==
Date: Wed, 16 Dec 2026 21:14:45 +0200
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
Message-ID: <ayLjJVweTf-SlMY5@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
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
In-Reply-To: <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>

On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
> 
> 
> On 12/16/26 13:46, Jarkko Sakkinen wrote:
> > I think it would make sense to support provisioning a dhchap key from an
> > encrypted key backed by a TPM trusted key.
> 
> Some background on where the keys come from today. nvme-cli has a
> daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
> them from a KMS (over KMIP) or from systemd credentials. A systemd
> credential can be bound to the TPM, including a PCR policy.
> 
> The plaintext is in user space for a short time in both cases. With your
> proposal, nvme-keysd could load an encrypted blob instead, and only the
> kernel would see the plaintext. That would help for locally stored keys.
> With a KMS, the secret arrives in user space anyway.
> 
> I think this can be a follow-up: another way to create a dhchap key,
> while the NVMe code still finds the key by its serial. Hannes, do you
> agree?

Thanks for very thoughtful response. The amount of work I request
is the amount of making it possible to extend the feature later;
or not doing anything that would block that path.

Keep in mind that I've not done a detailed look at your code, so
this a non-factual concern in that sense :-) I'll do this part
too later on.

> 
> Martin

Br, Jarkko
