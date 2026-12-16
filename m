Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426307;
	b=TJ7sVGjdebBW1m4wHg2dcPmMW5ljq+dwRK58RX2IE410R2yMDw4xEyYe8pvHJ1hwbFXk
	 xPwGAxcW6bHxPlbyvWI7SS/nD0MUyjianvd85MgGXGnKLwK4FJdy0eRgxisXGbXB9sup4
	 bD8HGlixAwHVtbNPBKT9CEhrO5TPjlsS89hy4GSYtqG5DilepZ/daBVQUVTCbCrekshZq
	 nIL4BfcyRY+HZ6n0E7E4JzVneO016+RgeoqUiLAFmBPkXu+Q+O94/ulYDx6G+4XyNC/T4
	 bvRFp9YfZWPZ2iRbRMM0Qeiq8Ix9H5noTzHDyJxTZsx/MUQR8qP2IipPc2iAVmA7T5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426307;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=MglR/qMreBLlBJrXXHwpiyeEKFE9gKsyqd+1CIgXlvk8ifIJUrq6mqrH1NO3Nf7ly1ri
	 kvpwzdHCOUANot7K8VeXNpUsW+rjxp/iw/yH47lKEbDdSYQqZYlpTMt0iHlRopX69PGId
	 i7G1LudYEYGuKuoMIZrjRXhlQL9WFZ2bU4qvBaFXh6Z+9tuOc4lKAoVvE44K/Qo7zSs/3
	 2t52rrhb+jTUtwBZNzYe2io6DwIUkdBEfMPFWt5lbtIMsU+nMB3aq+c+dPZc6fDlcr+dI
	 ehbP9XskqaSsU8eHJNK6gAgNF2Vo2JW3eg83ASl5ta6b0ca3o2t8LUQvzwcy8nPOIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BwujGKrL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hL49RS+f;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Vg2dWk5u;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ieh7ncKZ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647C2606A32C
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 13:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647C2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BwujGKrL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hL49RS+f;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Vg2dWk5u;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ieh7ncKZ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4B65221D88;
	Wed, 16 Dec 2026 13:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797426303; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=BwujGKrLiIjEyWZYLxv3nCYze7jhZ/OyQrFeDhWtSR78fTYd2UY3eRibn3LClBt/0/ioV8
	QrNy9XUuxVPuGCZ+xxYlL4Ym9Fqx/wPMuBnDrdoHp+FfSvrOSqLIVSqmfgf5bXZ94hxuIT
	rRZgzcIZfIRzBo5A8aMQNl8nZiPK5A8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797426303;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=hL49RS+fmIy3CTrywZl1/IgA8Az4Tt3u16ACXLsM0BFSUp19SoUk2mJmQrZ9gSOCrGAITy
	84wwuC6QS39loICw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797426302; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=Vg2dWk5u24FcPQXwYm8piXlF9HMvn+ucxmhzgxVdDocWs8xm/9kOO9odflYKMkui2yZPpc
	7BZy+Bj0lNDD3FrgJc6pVai0jYIKnDh5Mgbn2Wn+FE/KEx/WK6KiU12aOH8Gmm7oKLz2J2
	NnXZ2hlXpQGJIgF39X2eQZoQ7VnKbQw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797426302;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=Ieh7ncKZQAEfd+ZfOfGI8DdBhJLx+yY7iaQwwhpuZjlp5GHmgyw1d5UpXgeuOacKBI7p1M
	Vx3zWWB1UaNRW2CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EF67113408;
	Wed, 16 Dec 2026 13:05:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id epzNOH2MImt1TgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 13:05:01 +0000
Message-ID: <1f2930be-bf73-4e41-84fa-9ea2f3af2fc7@suse.de>
Date: Wed, 16 Dec 2026 14:05:01 +0100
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
Subject: Re: [PATCH v9 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-5-6fa48550137d@kernel.org>
 <sashiko-outbox-273002@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273002@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,grimberg.me:email,suse.de:email]
X-Spam-Score: -13.29
X-Spam-Flag: NO
X-Spam-Level: 

On 12/16/26 1:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme-auth: nvme_auth_stop() moved after key swap in
>    dhchap_*_secret_store()
> - [Low] nvme-auth: missing Fixes trailer for commit f50fff73d620
> --
> 
> commit 21daf0c8dc4ff7bfd4c0ec6789edaa94adc3f8b9
> Author: Hannes Reinecke <hare@kernel.org>
> 
>> nvme-auth: wait for authentication to finish when changing keys
>>
>> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
>> to complete on all queues. Otherwise the user might change the keys while
>> authentication is in progress, causing the authentication to fail and
>> I/O to be interrupted.
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
>> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> 
> [Severity: Low]
> This fixes a bug where dhchap_secret_store() and dhchap_ctrl_secret_store()
> returned without waiting for ctrl->dhchap_auth_work to finish.  Should this
> include:
> 
>    Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> 
Hmm. Yeah, obviously. Will do it.

>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 35f871e3e0c0a..6097a6795bba8 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
>> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   	if (!dhchap_secret)
>>   		return -ENOMEM;
>>   	memcpy(dhchap_secret, buf, count);
>> -	nvme_auth_stop(ctrl);
>>   	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>>   		struct nvme_dhchap_key *key, *host_key;
>>   		int ret;
>> @@ -864,7 +863,9 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   		kfree_sensitive(dhchap_secret);
>>   	/* Start re-authentication */
>>   	dev_info(ctrl->device, "re-authenticating controller\n");
>> +	nvme_auth_stop(ctrl);
>>   	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>> +	flush_work(&ctrl->dhchap_auth_work);
>>   
>>   	return count;
>>   }
> 
> [Severity: Medium]
> Does moving nvme_auth_stop(ctrl) after the key swap allow ctrl->host_key
> and opts->dhchap_secret to be replaced while authentication is already in
> progress?
> 
> ctrl->dhchap_auth_work can already be running when a sysfs write arrives,
> for example after __nvme_complete_rq() queues it on NVME_SC_AUTH_REQUIRED:
> 
> CPU0                            kworker
> dhchap_secret_store()           nvme_ctrl_auth_work()
>                                    nvme_auth_negotiate(ctrl, 0)
>                                      (admin queue uses old host_key)
>    ctrl->host_key = key;
>    nvme_auth_free_key(host_key);
>                                    nvme_auth_negotiate(ctrl, 1)
>                                      <-- I/O queue uses new host_key
>    nvme_auth_stop(ctrl);
> 
> The same regression applies to dhchap_ctrl_secret_store(), where
> ctrl->ctrl_key can change between nvme_auth_set_dhchap_reply_data() and
> nvme_auth_dhchap_setup_ctrl_response() within a single handshake, and both
> nvme_auth_negotiate() and nvme_auth_set_dhchap_reply_data() read the key
> pointers without holding ctrl->dhchap_auth_mutex.  Mixing old and new keys
> causes authentication to fail and interrupts I/O.
> 
> Because nothing serializes concurrent sysfs writers across the key swap and
> flush_work(&ctrl->dhchap_auth_work), a second writer entering while the
> first is waiting in flush_work() can also swap the key before reaching
> nvme_auth_stop(ctrl).  In addition, nvmf_connect_admin_queue() and
> nvmf_connect_io_queue() run chap->auth_work directly rather than through
> ctrl->dhchap_auth_work, so nvme_auth_stop(ctrl) and flush_work() do not
> synchronize with them.
> 
> Parsing the new key before nvme_auth_stop(ctrl) avoids disturbing active
> authentication on invalid input, while stopping authentication and
> serializing writers before replacing ctrl->host_key or ctrl->ctrl_key would
> prevent mid-handshake key changes.
> 
Reverted to the previous version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
