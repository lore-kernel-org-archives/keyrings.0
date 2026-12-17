Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494704;
	b=SOigdPovzUivKm+GrWl4uMB7QWC0jVypVZW2ciY17FsUWsMZI+J18JSrZ7R1ItVxcn2o
	 kTqYyZvf9KvHXjKmdfvZQexvU8kvX/dWvCgj0fd5jrBMJbVM2ekuEPBYsu8Ox/8h9HZvx
	 7qbCQsFUoHSTs4CVNb9gb0nzQCPRczNhHZbRnCsgeErOTu3SLUToM4IBKzWvSUDfGbXO2
	 arDm9kISLbuxxuvzAItC8fXBeXUwrTvH56c84HaYMktOIw5WamEZr4OUnkJB9leq/RO8F
	 XA1fjQEwSyaa1KuqyhTbxKdhb3y/BpB/MURKYMfyD2bhzqE5wy/rZVCnIZlieqopbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494704;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=TZAPbcgSL/tPeJ6M+1iGstvjaI8q/uQfmriRMdn9SOI=;
	b=FN2I7SYk2S7amktmFZIn7GZyUWHo3C5ctWgbcjIc6jBs2PUpleypYYel7uXvdtzJPWOp
	 U5C3T2EybMnLx/iBBosPmCjSl2pbjuwc9fx46LbJAc65rqctEZMilA7LHJSerL4ISkj81
	 yunpbrRouA+AQaQCTVrzrHsz6ONt3it+zgsnWMGJ0UTF69zPX4IW5ncu1gv63t46ypnOI
	 kJWgeJ4tUsQAyG3tixerXVIC/URdPDnl3i3BeO+sPgjJ5wZZusY7fS9hpEjsLc6AKDPQ+
	 1g6VMxq3JPr/SC78kmOEIoADymf+0SNXjLSIDWSJz+9kVQhuRoWmbwIqbrVbrT+hQIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iSpHxMjr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IkTgPTGr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iSpHxMjr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IkTgPTGr;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DF6606A329;
	Thu, 17 Dec 2026 08:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DF6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iSpHxMjr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IkTgPTGr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iSpHxMjr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IkTgPTGr
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8DF1C22463;
	Thu, 17 Dec 2026 08:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797494698; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TZAPbcgSL/tPeJ6M+1iGstvjaI8q/uQfmriRMdn9SOI=;
	b=iSpHxMjrxjBpbgbsjRmJ8u455Pv4LmNSBcFy7FG1A+hZwv6D2j06bRHRiDK3tX2auDvk5D
	gsA62XiTeY9wpXx6wvTvdag4kMnVHDovNy7DfZMwxaZCcAK2L1z432x/zDsDVCmizGBf6x
	oAn/EgHQvVZNXVXU8Di1nXqiFyLiFsI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797494698;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TZAPbcgSL/tPeJ6M+1iGstvjaI8q/uQfmriRMdn9SOI=;
	b=IkTgPTGrMEmxwObO8tvYdsl2DiTPTUXs8ZdqWM5ZAwI/zKABXDfwrp/FP8w25uhuLdYUWz
	Um975EaZrkYfhBBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=iSpHxMjr;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=IkTgPTGr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797494698; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TZAPbcgSL/tPeJ6M+1iGstvjaI8q/uQfmriRMdn9SOI=;
	b=iSpHxMjrxjBpbgbsjRmJ8u455Pv4LmNSBcFy7FG1A+hZwv6D2j06bRHRiDK3tX2auDvk5D
	gsA62XiTeY9wpXx6wvTvdag4kMnVHDovNy7DfZMwxaZCcAK2L1z432x/zDsDVCmizGBf6x
	oAn/EgHQvVZNXVXU8Di1nXqiFyLiFsI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797494698;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TZAPbcgSL/tPeJ6M+1iGstvjaI8q/uQfmriRMdn9SOI=;
	b=IkTgPTGrMEmxwObO8tvYdsl2DiTPTUXs8ZdqWM5ZAwI/zKABXDfwrp/FP8w25uhuLdYUWz
	Um975EaZrkYfhBBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 993661348F;
	Thu, 17 Dec 2026 08:04:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id L0lAIamXI2udAgAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 08:04:57 +0000
Message-ID: <c9679b24-c2a3-412a-b9cc-9560827cb076@suse.de>
Date: Thu, 17 Dec 2026 09:04:57 +0100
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
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
To: Jarkko Sakkinen <jarkko@kernel.org>,
 Martin Belanger <martin.nvme.dev@gmail.com>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
 <ayLjJVweTf-SlMY5@kernel.org> <ayLotkoKqplCNUgI@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <ayLotkoKqplCNUgI@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8DF1C22463
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_TO(0.00)[kernel.org,gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:email,suse.de:dkim]
X-Spam-Level: 
X-Spam-Score: -13.00

On 12/16/26 8:38 PM, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 09:14:49PM +0200, Jarkko Sakkinen wrote:
>> On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
>>>
>>>
>>> On 12/16/26 13:46, Jarkko Sakkinen wrote:
>>>> I think it would make sense to support provisioning a dhchap key from an
>>>> encrypted key backed by a TPM trusted key.
>>>
>>> Some background on where the keys come from today. nvme-cli has a
>>> daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
>>> them from a KMS (over KMIP) or from systemd credentials. A systemd
>>> credential can be bound to the TPM, including a PCR policy.
>>>
>>> The plaintext is in user space for a short time in both cases. With your
>>> proposal, nvme-keysd could load an encrypted blob instead, and only the
>>> kernel would see the plaintext. That would help for locally stored keys.
>>> With a KMS, the secret arrives in user space anyway.
>>>
>>> I think this can be a follow-up: another way to create a dhchap key,
>>> while the NVMe code still finds the key by its serial. Hannes, do you
>>> agree?
>>
>> Thanks for very thoughtful response. The amount of work I request
>> is the amount of making it possible to extend the feature later;
>> or not doing anything that would block that path.
>>
>> Keep in mind that I've not done a detailed look at your code, so
>> this a non-factual concern in that sense :-) I'll do this part
>> too later on.
> 
> With dm-crypt, trusted keys is the direction where we are at my work we
> are considering shifting the school laptop org-provisioning process
> (only provisioned laptops get to the cloud).  It's just so flexible at
> initramfs when you can pass on a serial gotten from payload.pem to
> dm-crypt, and after that just drain the trusted key out, and let the
> boot process continue forward.
> 
> I.e., while you can throttle your way out with e.g., /dev/tpmrm0,
> it's also management/flexibility update for all of this (which
> often tends to translate into better security overall).
> 
The only 'real' restriction with these patches is that keys are
lookup up by serial number in the session keyring via
user_key_lookup(). If that works with trusted keys we're good.
If not we'll have to work on that, but as a separate patchset.
With the current patchset we only should ensure that we don't
conflict with your series.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
