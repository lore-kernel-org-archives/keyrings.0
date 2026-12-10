Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901309;
	b=eOAo9GPPsT+mef5enJm81X0D7qTTM8hOR5X5BSsgkLNBXvpntsmDGY4dS/P0Ryxz/soq
	 7Y4Vyt/TSpDCIbRgDZKveyBjjhL0AdGS2TUSdiR0/nJwbj+QC5W7y4IONy4mmELuViilY
	 yqAigxgNiYZ6xj53pNpc6VXmuHJDqDVZvwv8GUFshPt5SfWQiaPiaw2MCMDpZ3v0/+fx0
	 28cbT1ZNQX2EoOigbVYXP4ooMCTUos7y7IaSpXZ4S5tcr56RTru1oMxQVXWh4+3cGMaW5
	 M8v1HQ6JJm5F5J9pHHtP9ZrU5FYanJUQS7RFsTWdnYhQiBmx50b6QYec+oQOAOxMMJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901309;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=4uC9VbPfMNe8GwYHMsmCr6OY+z9hsSCxYv53UX8BB/6+juCGJJR726sN3ybc4DIXihx1
	 v4vPqwEC5325zvF9ejGSZvMZ1wGK6ZHxDyHV6txlwRp97KyoTVh94jXLDLM8e1Hj2dyFd
	 9DpaDfYzoW98zeeBM7Q+QxPuN5LaKxozuo7GVg+sxub//4Ox1dT5vrXFBjlax7syBQ7KA
	 uSUS8OjLoYY0UmIN0lbz7yB9VaOffFUt7auxxiHCnEgjS+4vfJd1vLnrgdR7Y0UobKNNp
	 wzqg3RmTYsurUNfqFfb+67d7EY6KIcRPImSHSMhvKDxCOoPGsQ3qsBXi+dwgg290jJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LYFMKpB2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ACz4QmFM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vtfobSmV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="lnd8/E4R";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22148606A325;
	Thu, 10 Dec 2026 11:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22148606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LYFMKpB2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ACz4QmFM;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vtfobSmV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lnd8/E4R
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 621CC1F7B1;
	Thu, 10 Dec 2026 11:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796901307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=LYFMKpB2/WkbeGsl4IeKqb+V5RGOgAeyXWRrgrtdTWfN1Yd0EYck13FNzVkrQmUp/BJlTY
	quW1mdkYfwqONGnTUOw6FMfFh6boEIgfsPrpGlABiULGcgwXra5yx+RFzWCNvgT8XYwnh2
	FGcbhOAKVDyAQnoAOprVkmr6PD+6/Wc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796901307;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=ACz4QmFM1ncD422O2amupRETHAbk5PTBHoOkkJLTIfcPadeRy96nSX4nlZSPGrfGPshEBh
	MLIb7nRy1XHBG6Bw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796901306; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=vtfobSmV/cJQ/pqlrBHyzBPNuYSXGq+pHm2iXXkegp5SEvR7Bimam8yZsQm7y1uo90yACQ
	L88Gi0zsCbFpQiGoeQw/Fdyhp/T/Q0YRHKecnXVkzjZ1X0mSS1PH/mMF6nWCRF68eTIU5m
	x5wa/m3mDyzgpGV97vYsN+msSl95SjA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796901306;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=lnd8/E4RcuZdGwRVh/sgA3OQotXtkHDz5sHedR/ukzzDb/I0AzjdSzlDrKolatQSaezjNE
	gKwtzNCfF8Iy0fBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DB46A13A56;
	Thu, 10 Dec 2026 11:15:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jcTLLLmJGmvjLQAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 10 Dec 2026 11:15:05 +0000
Message-ID: <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Date: Thu, 10 Dec 2026 12:15:05 +0100
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261209034938.GE2380@sol>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[20];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org,lists.infradead.org,vger.kernel.org,gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.79
X-Spam-Flag: NO
X-Spam-Level: 

On 12/9/26 4:49 AM, Eric Biggers wrote:
> On Tue, Dec 08, 2026 at 01:21:02PM +0100, Hannes Reinecke wrote:
>> Hey all,
>>
>> the current NVMe authentication code is using a hand-crafted key
>> structure; idea was to have the initial implementation with a minimal
>> set of dependencies.
>> (And me not having a good grasp on how to use the kernel keyring :-)
>> That had the drawback that keys always had to be specified on the
>> nvme-cli commandline, which is far from ideal from a security standpoint.
>>
>> So this patchset switches the authentication code over to use
>> 'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
>> (namely argument to 'nvme connect') remain the same, but the key data
>> is converted into keys which are stored as a new key type 'dhchap' with
>> a random UUID as description in the .nvme keyring.
>>
>> With this I have updated the dhchap arguments to 'nvme connect' and
>> the configfs interface to either be the keydata (ie the original
>> interface), a key description, _or_ a key serial referring to a
>> pre-populated dhchap key in the kernel keyring. This allows for external
>> provisioning of keys and avoids the security risk from having to specify
>> the key data on the kernel commandline.
>>
>> The entire patchset can be found at
>> git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
>> branch dhchap-keyring.v8
>>
>> As usual, comments and reviews are welcome.
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> 
> This seems to have left most of the things we discussed on v6
> unaddressed.  The cover letter also omits the real motivation(s).
> 
Ah, right, yeah, forgot to update the description. Will be doing that.

But coming back to the design:
I am trying to address two things here:
1) Avoiding having to specify the keys on the nvme-cli commandline
and/or sysfs representation.
2) Allow for external provisioning of the keys.

DH-HMAC-CHAP keys do not have a nice 'identity', so there really
is no 'name' which would reference to the matching key details.
So without the keystore the only alternative is to read it either
from a file (which just moves the problem), or from stdin (which
won't work for sysfs).
But using the keystore gives us exactly this: an abstract identifier
(by virtue of the key serial) allowing us to reference the correct key.

And for external provisioning the problem is that DH-HMAC-CHAP keys are 
tied to a host/subsystem combination. But the host userspace/sysfs 
representation is actually the nvme controller, which is referenced by
the host, the subsystem _and_ the port used for the connection.
So if we were delegating it to nvme-discd we would need to iterate all 
controllers, exchange the authentication on all controller, and hope 
that everything goes well here as _undoing_ that operation will be hell.
So using the keystore is _way_ easier.

And having phrased it like that, I _do_ need to update the description.

I don't think that your argument about mismatching semantics
between the key subsystem and the storage holds here; for DH-HMAC-CHAP
authentication we only require the key to be present during the actual
authentication protocol. Once that is done the key itself is no longer
used, and in particular a removed or changed key does _not_ affect the
running connection. So lifetime issues are not really a concern.

Your argument about 'request_key()' is true, though; I will drop the
respective patch.

And, of course, I'd be happy to address any other issues you might have.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
