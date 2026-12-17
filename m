Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496699;
	b=ysyAA8O9Yls0QKqhdUPNkLZFYT1QlPBQmODpUKY6zRv6H9eDbYsomC2aOjfU54Y3Jmca
	 SfrO2cWS2+U9LhM4oT8CoCfrIhFafMi2lhWxw4hKZtSWhVw9tDhJLM8OLAtaslDerjhGZ
	 cavfHhiVsF7TZukGuvBeR8s8DM34ZWg8eBicoNYpjEvhnBzvRwIDpq1ZvHRoXbsITqM67
	 cAwpWIgb0nSR9ImJrdiOsrCTPcnaFlv49YHOHA5yMslBT8D1MlyoBrXWKfRi0FFkAUEOz
	 PuWo6rLlcOBVW3TGoiOC4+FFVh36AhwHyEAzRSw+zC9uj0wS7F1dpKhh1v0U7rrn26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496699;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GeEFEqwE/Jx9C6Vr0rxGtQgYN4SRZXbbeI+xZHAAkUc=;
	b=zf/VagpFPNF6nntIrQ8gYPmZI4BXveyUGTbRpA7JQZp9RLITUQG2jMgxQ86jfP4ETdv2
	 YzDLO2mkLiubA9fHW3oH2ygjyGOREjxaI33U0hsCi0nzhcu49ehZk7Dk4+O9+L+2tMFCk
	 t1TmU9FJGp3BVdeG0SwBmPke3Gk+K8Y2aPxy8cYPgK+NsRtlJ7/Wikt5SXjEB/9aZnWD3
	 KXzCiMkUyGK92kDbj6arCQrLcmODw7DSW6GKfee83qz1HJi5UqucXTlvEY1cm87tj9Zr+
	 9C3qWPPpiei/VHgu/aD7A4tRAdk1vpt+Dm9Al2UZx50aMUxKMr1mOXZ0azyKU5vvVlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2PfqHFi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BB49C606A6A3;
	Thu, 17 Dec 2026 08:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2PfqHFi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CE10C1F00936;
	Thu, 17 Dec 2026 08:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496699;
	bh=GeEFEqwE/Jx9C6Vr0rxGtQgYN4SRZXbbeI+xZHAAkUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T2PfqHFiSXc41x/CZLn+3mdPLpMMcFQ609f7hjjJ7KaA6kuJWKMYpAMkwEJ+fMhO/
	 nL8o+uXsYB69MRWUM4JCD8CIipyZqQW5Hv/+8NAE/TYC1QdCFV0zsP41BPPsAKYsPU
	 eU1hCEmyH8+g/rv3nmlekJtKyeOnRYsb9NKvaGY5qg3q2aLKqzBChLlobmsjzJGxdH
	 swLg2d+SlhM+bzMCWvZJayuRgFIFt3DnbrAV+MMhjq9zIf9Y8bp+N0BuFWdqDwBSPU
	 GS0Y65yV+egJpqsXa+xJjSghf6OXA0YoFVqktv0N5blSlUA+jTpJR1POBgJLObtx5p
	 SSJDA6lBuZsxQ==
Date: Thu, 17 Dec 2026 10:38:15 +0200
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
Message-ID: <ayOfd_5tLFD30UI6@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
 <ayLjJVweTf-SlMY5@kernel.org>
 <ayLotkoKqplCNUgI@kernel.org>
 <c9679b24-c2a3-412a-b9cc-9560827cb076@suse.de>
 <ayOeFw4YZpWJYdBr@kernel.org>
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
In-Reply-To: <ayOeFw4YZpWJYdBr@kernel.org>

On Thu, Dec 17, 2026 at 10:32:27AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 17, 2026 at 09:04:57AM +0100, Hannes Reinecke wrote:
> > On 12/16/26 8:38 PM, Jarkko Sakkinen wrote:
> > > On Wed, Dec 16, 2026 at 09:14:49PM +0200, Jarkko Sakkinen wrote:
> > > > On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
> > > > > 
> > > > > 
> > > > > On 12/16/26 13:46, Jarkko Sakkinen wrote:
> > > > > > I think it would make sense to support provisioning a dhchap key from an
> > > > > > encrypted key backed by a TPM trusted key.
> > > > > 
> > > > > Some background on where the keys come from today. nvme-cli has a
> > > > > daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
> > > > > them from a KMS (over KMIP) or from systemd credentials. A systemd
> > > > > credential can be bound to the TPM, including a PCR policy.
> > > > > 
> > > > > The plaintext is in user space for a short time in both cases. With your
> > > > > proposal, nvme-keysd could load an encrypted blob instead, and only the
> > > > > kernel would see the plaintext. That would help for locally stored keys.
> > > > > With a KMS, the secret arrives in user space anyway.
> > > > > 
> > > > > I think this can be a follow-up: another way to create a dhchap key,
> > > > > while the NVMe code still finds the key by its serial. Hannes, do you
> > > > > agree?
> > > > 
> > > > Thanks for very thoughtful response. The amount of work I request
> > > > is the amount of making it possible to extend the feature later;
> > > > or not doing anything that would block that path.
> > > > 
> > > > Keep in mind that I've not done a detailed look at your code, so
> > > > this a non-factual concern in that sense :-) I'll do this part
> > > > too later on.
> > > 
> > > With dm-crypt, trusted keys is the direction where we are at my work we
> > > are considering shifting the school laptop org-provisioning process
> > > (only provisioned laptops get to the cloud).  It's just so flexible at
> > > initramfs when you can pass on a serial gotten from payload.pem to
> > > dm-crypt, and after that just drain the trusted key out, and let the
> > > boot process continue forward.
> > > 
> > > I.e., while you can throttle your way out with e.g., /dev/tpmrm0,
> > > it's also management/flexibility update for all of this (which
> > > often tends to translate into better security overall).
> > > 
> > The only 'real' restriction with these patches is that keys are
> > lookup up by serial number in the session keyring via
> > user_key_lookup(). If that works with trusted keys we're good.
> > If not we'll have to work on that, but as a separate patchset.
> > With the current patchset we only should ensure that we don't
> > conflict with your series.
> 
> I don't believe there is conflict. Trusted keys are regular kernel keys,
> and lookup_user_key() is agnostic to the key type.
> 
> Once instantiated, it is just a trusted key with a serial number, as
> before.

One use case that is simply not possible with /dev/tpmrm0 is that
policy-enhanced trusted keys could be also passed to kernel before
it starts running from firmware/bootloader as a PEM blob. It is
not part of my patch set but it sets basic enablers for this.

And generally I think it would be pretty ideal world is basic
platform tied block device unlocking applications would not
require a huge stack but you could get that with not much
else than just kernel.

Br, Jarkko
