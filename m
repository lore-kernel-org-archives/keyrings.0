Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603290;
	b=epDkaJqetrlmCBXFMDz2u/NL4NaO2YaGniIaBEmtFEDk9BmQ2p7TR4cvAc8Bj5eRQqCl
	 zdMHfTFhjYDoC/ZAc73ADn4+ioFlkHge9SRyNyznv5k9X+BS4muVBKwIdFjCQbOKKHF8q
	 a+TRGHfOMuIDj1tUHpvWlQLuO3QYWbHE8aMqTpwfF9a/65gS5UCuauYsp9TEQmM7kFTgM
	 moePN3yIY7A03z8dEFFOZpQAwRVOOuB4t/cq21AwfF3TP5o0nZG0KaqNFaApsLX20LzP0
	 Ge9JQLN8A+2g2B06dxbqjVFlll0/pj2vhkGbNCw7Q1QGOvD5xm2L6HV+1MhuT9NEVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603290;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=9TIDmlAN0tTsF+29K2AEdBXpYAlmRJXLYOStKCvV8Uo=;
	b=ti3yHZZ40hzr8qbCAgUwaJSfZrxMVQN/pUewWXikS+6QqM+EKvuoBxx7AGkavi8pNvBS
	 mqgTfyaEZq5D+CIKpLdNkDIzO8DlhhRM31EBo+Xte47CayFAqsMg46XpMkInVL1m0Z3/n
	 0+DSTXRnMK9CoKikzes7irXeOA2ud7wVh7HZbJqC74J6/xq/cp911bMHQJUjEyRAt7PQg
	 graoCI6JIjOFH3lnmmTKcvpL8I/y/t3boQwoUKLdgUY9j8ay82awta13oC+8jh4zuTCq0
	 y7eGFa47WcTkbnzeW1x6qc9vBuVrL/W01GHeXmjZBHA8pJKeF3il4oxWKLODoeIpioA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aa+2YLnD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qZqSC1N+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aa+2YLnD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qZqSC1N+;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13D6606A331
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 14:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E13D6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aa+2YLnD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qZqSC1N+;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aa+2YLnD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qZqSC1N+
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9C6E222440;
	Fri, 18 Dec 2026 14:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797603287; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TIDmlAN0tTsF+29K2AEdBXpYAlmRJXLYOStKCvV8Uo=;
	b=aa+2YLnDm66XnjBBSQn7AiFChGTk3B0DCxqzzUQxmNOH1kP/E1C1Xv7ZygivyeRk+qrvzn
	oaLZZ7wowoO4J0EBQCjKM9VQVP0gc9zPM/QMAMsabTdIkRKD+jbIxqw5OZA7bHo1a1W6/j
	4FslJ+YZKZYVssAmtD02nx8Ub/kH43g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797603287;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TIDmlAN0tTsF+29K2AEdBXpYAlmRJXLYOStKCvV8Uo=;
	b=qZqSC1N+304/fXjJqar8AyAFNstlqE5395Q11vX+gxOi50ajrnG+4hQ+Ug8bN6LB7iZ2Jg
	OMh9d3nwmrPrrODA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=aa+2YLnD;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=qZqSC1N+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797603287; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TIDmlAN0tTsF+29K2AEdBXpYAlmRJXLYOStKCvV8Uo=;
	b=aa+2YLnDm66XnjBBSQn7AiFChGTk3B0DCxqzzUQxmNOH1kP/E1C1Xv7ZygivyeRk+qrvzn
	oaLZZ7wowoO4J0EBQCjKM9VQVP0gc9zPM/QMAMsabTdIkRKD+jbIxqw5OZA7bHo1a1W6/j
	4FslJ+YZKZYVssAmtD02nx8Ub/kH43g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797603287;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9TIDmlAN0tTsF+29K2AEdBXpYAlmRJXLYOStKCvV8Uo=;
	b=qZqSC1N+304/fXjJqar8AyAFNstlqE5395Q11vX+gxOi50ajrnG+4hQ+Ug8bN6LB7iZ2Jg
	OMh9d3nwmrPrrODA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1D3321348F;
	Fri, 18 Dec 2026 14:14:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZRB6Bdc/JWsfbQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 14:14:47 +0000
Message-ID: <bd570a3a-5caf-48e8-b96d-483bd4b65691@suse.de>
Date: Fri, 18 Dec 2026 15:14:46 +0100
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
Subject: Re: [PATCH v11 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-5-4f55c49de35a@kernel.org>
 <sashiko-outbox-277774@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277774@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 9C6E222440
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.50

On 12/18/26 2:25 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-auth: UAF and double-free of dhchap secret across
>    nvme_auth_stop()
> - [Medium] nvme-auth: missing outer serialization in dhchap secret sysfs
>    stores
> --
> 
> commit 4cbef95a7358efccc52db48533a18a01c15c67d8
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: wait for authentication to finish when changing keys
> 
> This commit moves nvme_auth_stop() after key validation in
> dhchap_secret_store() and dhchap_ctrl_secret_store(), and adds
> flush_work(&ctrl->dhchap_auth_work) after queuing re-authentication so
> the sysfs store waits for authentication to complete.
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 35f871e3e0c0a..13f3229b36a53 100644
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
>> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   			return ret;
>>   		}
>>   		kfree_sensitive(opts->dhchap_secret);
>> +		nvme_auth_stop(ctrl);
>>   		opts->dhchap_secret = dhchap_secret;
> 
> [Severity: High]
> Can moving nvme_auth_stop() after kfree_sensitive(opts->dhchap_secret)
> cause a use-after-free or double free of opts->dhchap_secret?
> 
> nvme_auth_stop() calls cancel_work_sync(&ctrl->dhchap_auth_work), which
> blocks until active authentication finishes across all queues.  Because
> nothing locks opts->dhchap_secret across sysfs callbacks, the freed
> pointer stays exposed during that wait:
> 
I've moved the call to kfree() after nvme_auth_stop().
That should be sufficient here.

> CPU0                              CPU1
> dhchap_secret_store()
>    kfree_sensitive(opts->dhchap_secret)
>    nvme_auth_stop(ctrl)
>      cancel_work_sync(...)
>                                    dhchap_secret_show()
>                                      sysfs_emit(..., opts->dhchap_secret)
>                                        <-- use-after-free
>    opts->dhchap_secret = dhchap_secret
> 
> A concurrent writer in dhchap_secret_store() similarly reads the freed
> string in strcmp() and passes the same pointer to kfree_sensitive() a
> second time, causing a double free.  dhchap_ctrl_secret_store() has the
> same regression for opts->dhchap_ctrl_secret.
> 
> Calling nvme_auth_stop(ctrl) before freeing the old secret avoids
> widening this window, and synchronizing pointer replacement with readers
> avoids the race.
> 
> Later patches in the series (commit "nvme-auth: switch to use 'struct
> key'" and commit "nvme: parse dhchap keys during option parsing") remove
> these option string frees, but this commit breaks bisectability and
> carries a Fixes tag for standalone stable backports.
> 
>>   		host_key = ctrl->host_key;
>>   		mutex_lock(&ctrl->dhchap_auth_mutex);
>>   		ctrl->host_key = key;
>>   		mutex_unlock(&ctrl->dhchap_auth_mutex);
>>   		nvme_auth_free_key(host_key);
>> -	} else
>> +	} else {
>>   		kfree_sensitive(dhchap_secret);
>> +		nvme_auth_stop(ctrl);
>> +	}
>>   	/* Start re-authentication */
>>   	dev_info(ctrl->device, "re-authenticating controller\n");
>>   	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>> +	flush_work(&ctrl->dhchap_auth_work);
>>   
>>   	return count;
>>   }
> 
> [Severity: Medium]
> Without an outer lock spanning nvme_auth_stop(), the key swap,
> queue_work(), and flush_work(), can flush_work(&ctrl->dhchap_auth_work)
> return before authentication runs?
> 
> kernfs only serializes writes per open file descriptor, so concurrent
> writes to dhchap_secret and dhchap_ctrl_secret can interleave:
> 
> CPU0                              CPU1
> dhchap_secret_store()
>    ctrl->host_key = key1
>    queue_work(nvme_wq, &ctrl->dhchap_auth_work)
>                                    dhchap_ctrl_secret_store()
>                                      nvme_auth_stop(ctrl)
>                                        cancel_work_sync(...)
>    flush_work(&ctrl->dhchap_auth_work)  <-- returns without running
> 
> Because cancel_work_sync() cancels CPU0's pending work before it starts,
> CPU0 returns to userspace before authentication runs on any queue.
> 
> Concurrent sysfs stores, or __nvme_complete_rq() queuing
> ctrl->dhchap_auth_work after nvme_auth_stop(), can also swap keys
> mid-handshake because ctrl->dhchap_auth_mutex is dropped between steps
> in nvme_queue_auth_work(), causing authentication failures.
> 
> Direct callers of nvme_auth_negotiate() (nvmf_connect_admin_queue(),
> nvmf_connect_io_queue(), and tls_configured_key_store()) also bypass
> ctrl->dhchap_auth_work, so nvme_auth_stop() does not wait for them, and
> nvme_ctrl_auth_work() exits early during reconnect.
> 
> Finally, nvme_auth_set_dhchap_reply_data() and nvme_auth_negotiate()
> read ctrl->ctrl_key and ctrl->host_key without ctrl->dhchap_auth_mutex.
> dhchap_ctrl_secret_store() has the same serialization gaps.
> 
As already outlined, this is a false positive.
Yes, the sysfs store might return before the authentication has run,
but that is precisely the same behaviour which we have now.
This patch is primarily there to throttle multiple writes to the
same attribute, which otherwise would cause a series of 
re-authentication runs and and a possible DoS attack vector.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
