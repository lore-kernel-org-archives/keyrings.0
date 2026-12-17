Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496347;
	b=OTp8ctkwyNwrGH+t3Av0tp7z6DE8YGxdwjKyTWZdU693bzbb8aPVMhuFHpoiG8IAbAxK
	 FjUqPa3wjEue4B+GR7JorJb2HAM1EBkvwEADo3sonSXotol/pks3zGVwETz2n8tcWHIuT
	 JBIsjD8zAFykhRp+tw854vM12qkVSmPSxAhs3b+VgVVadjS6YBmv2vV0peKSt9klZfrKw
	 6TcsP2wp3xCOMoTgT/l2voQCeyq7iWqRULRtUfHGKp02n/drntcNVsH+2SQrw1AKZapgj
	 KEnIKCTBQFYQVwZtJ1sjaIwydlSnP9JcEzYNepR6VuslIj8jkQFrh2Ty0hpiSiNibYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496347;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FBwW+hguSf6MrPo9TXPY+Jk6XNRX+/DL7QptdtCTATc=;
	b=OPLm0m82lBdZFHgD3kX/CURbPRPMJp8+Kkt0cP0XwokK43XJGshjdHNDbBhW/Q4/37a8
	 FA5+XMzIipr6CebRFCJgA4ma8esXMdMC2YcDpmK++7QBNfKhn63zriOZbh7p99zeHGO1M
	 vfp7uYe002bCI1M4sYp5LByFPxSmxM/+1PQOZIhqYeBQEMsLtKg6aGcr6x2p0vKI8Rb5B
	 T8vi/oA5V32x+s/DzHzKkrR9KbvuI8NpNuPF2xxo+QujBMAnhR3ej/vtKeqQA/PmI//2H
	 OAUjoYDkQv4hbj7Dvg9SZXnTvKk7kZOVUvt2Xz6RwjaC9qV7lYZIcTpc/XIlVIcPnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kFK/jo0v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7DA31606A331;
	Thu, 17 Dec 2026 08:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFK/jo0v
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A483B1F00936;
	Thu, 17 Dec 2026 08:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496347;
	bh=FBwW+hguSf6MrPo9TXPY+Jk6XNRX+/DL7QptdtCTATc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kFK/jo0vOBDBlFu4nfw4WyBl86srBctywODoxdBOfkltSuLKf2/qW9c8xPYMDQ7UR
	 hUHuLawkMYpBiek2WTL8JBLxe8i/bCfXf4/ZXxf5drLUnouaDCSMWMf7ZWtDKNyeun
	 wyQGx+5u2WJGtMOlHk4ot8dPjvUvvLXz1aLrk9jqHkxO0ZJxSN/jGJlDdHLY7TChXK
	 kMLYtM4n3c3SRjH6XzJP9Gg0nqPm9PzJEsFxprD3ogUfFrb6O1+ZOPKt1y2BjiUjzA
	 ufHpnJ8QjY2z2tpOvlEBQ5iqCB1cOgWc82R+6IV2jwy4sMZNEYdsQUHF+//WeYJ5Gy
	 TZGioi1pX15ww==
Date: Thu, 17 Dec 2026 10:32:23 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hannes Reinecke <hare@suse.de>
Cc: Martin Belanger <martin.nvme.dev@gmail.com>,
	Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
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
Message-ID: <ayOeFw4YZpWJYdBr@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
 <ayLjJVweTf-SlMY5@kernel.org>
 <ayLotkoKqplCNUgI@kernel.org>
 <c9679b24-c2a3-412a-b9cc-9560827cb076@suse.de>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c9679b24-c2a3-412a-b9cc-9560827cb076@suse.de>

On Thu, Dec 17, 2026 at 09:04:57AM +0100, Hannes Reinecke wrote:
> On 12/16/26 8:38 PM, Jarkko Sakkinen wrote:
> > On Wed, Dec 16, 2026 at 09:14:49PM +0200, Jarkko Sakkinen wrote:
> > > On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
> > > > 
> > > > 
> > > > On 12/16/26 13:46, Jarkko Sakkinen wrote:
> > > > > I think it would make sense to support provisioning a dhchap key from an
> > > > > encrypted key backed by a TPM trusted key.
> > > > 
> > > > Some background on where the keys come from today. nvme-cli has a
> > > > daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
> > > > them from a KMS (over KMIP) or from systemd credentials. A systemd
> > > > credential can be bound to the TPM, including a PCR policy.
> > > > 
> > > > The plaintext is in user space for a short time in both cases. With your
> > > > proposal, nvme-keysd could load an encrypted blob instead, and only the
> > > > kernel would see the plaintext. That would help for locally stored keys.
> > > > With a KMS, the secret arrives in user space anyway.
> > > > 
> > > > I think this can be a follow-up: another way to create a dhchap key,
> > > > while the NVMe code still finds the key by its serial. Hannes, do you
> > > > agree?
> > > 
> > > Thanks for very thoughtful response. The amount of work I request
> > > is the amount of making it possible to extend the feature later;
> > > or not doing anything that would block that path.
> > > 
> > > Keep in mind that I've not done a detailed look at your code, so
> > > this a non-factual concern in that sense :-) I'll do this part
> > > too later on.
> > 
> > With dm-crypt, trusted keys is the direction where we are at my work we
> > are considering shifting the school laptop org-provisioning process
> > (only provisioned laptops get to the cloud).  It's just so flexible at
> > initramfs when you can pass on a serial gotten from payload.pem to
> > dm-crypt, and after that just drain the trusted key out, and let the
> > boot process continue forward.
> > 
> > I.e., while you can throttle your way out with e.g., /dev/tpmrm0,
> > it's also management/flexibility update for all of this (which
> > often tends to translate into better security overall).
> > 
> The only 'real' restriction with these patches is that keys are
> lookup up by serial number in the session keyring via
> user_key_lookup(). If that works with trusted keys we're good.
> If not we'll have to work on that, but as a separate patchset.
> With the current patchset we only should ensure that we don't
> conflict with your series.

I don't believe there is conflict. Trusted keys are regular kernel keys,
and lookup_user_key() is agnostic to the key type.

Once instantiated, it is just a trusted key with a serial number, as
before.

> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

Br, Jarkko
