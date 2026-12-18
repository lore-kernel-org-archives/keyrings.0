Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594194;
	b=eTylo6UAZiM89KzFnMcbAVbq2DG9CfKRkhew3lahpIZ0FXeIiTmKTCe0yCoLRC2NV6IU
	 //cQgALeqJ8AdD2bYaCMtOH+BMuUSZj4EIC55u3LlSfo+Zm5tdYpse7JEmQM36a2pFK5B
	 nR1N+nVHAr9bTjDjv6UFbMk5KLRT0ovnf2nviY36Qf4YIoFLICfHhFEHkTFFNq20cG8QC
	 CsxqAu3lAeRz7d0qmDCFBjAUzBcYPbuTr68dZ72zVoWC8iVSd+5CELYDUg7lWa9mKTE7R
	 bxDKZlktddobj++o4BOhdWTdx+vUFlvQ3Jn44K335ubCm3lbCCJQd++I+x4aIq1Grzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594194;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=t6lH9wfjMQCTLAhpiJOLiHTl5/cGrnBwdJY0zYi3ZjA=;
	b=1gkq0Q89BaTLHYC8HzL5vX8TJhIxxh1KHFJ3zgA7C3AmBqwU+45XBrv+zDTP606FgGbd
	 gYItn1Ol0lCFEmJAmhC/L6pPSv5SoVVvKRiGQPClrPORtyHzbxAc7srIgZA+dhvIxZOMx
	 4W/qCOc7YN6oL14IJTwecTI4qKlFPXQfrqZSnwMXV+UmteKIgWqiI0PkyL9q7SImptaqV
	 RmECpLb2XIFIpc4tsI4rvy3BNiScUg952cj+Qv8jcWp4xyB+MPOzvz9iKtAfnkzZSvhkw
	 Aq2oa/oF3y7pD0D1+hjyUJApTa3m23JpyCUyZWXGD+UuJczQg33vhE6FWO0GRHkmlKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pKs9mAbp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2n4niGbh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pKs9mAbp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2n4niGbh;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9093606A32E
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 11:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9093606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pKs9mAbp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2n4niGbh;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pKs9mAbp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2n4niGbh
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id AE0802242F;
	Fri, 18 Dec 2026 11:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594191; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6lH9wfjMQCTLAhpiJOLiHTl5/cGrnBwdJY0zYi3ZjA=;
	b=pKs9mAbp0lwVMfBs2pTfjL1+1Lq+wXotc/LsFpegLDe/zFbhn2+mQhc3Sfv3zqS4/8gKno
	TS4tOgPu0ToyJekxMnU7han1GeR/rYYin7wafVuxNTJmAAgnH4BgVj90yOCMPgGrpAFfXl
	lbtbYaqZZWvGd4taIdRCqpQ9uhxEmTc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594191;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6lH9wfjMQCTLAhpiJOLiHTl5/cGrnBwdJY0zYi3ZjA=;
	b=2n4niGbhAvmsUqlUOhn6EmZ5es5FvrMzv7wfijCZQGBOkb8Zpp4nou/SPOIBzMW+T1JoHf
	3XG+53K4DyAkCDDg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594191; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6lH9wfjMQCTLAhpiJOLiHTl5/cGrnBwdJY0zYi3ZjA=;
	b=pKs9mAbp0lwVMfBs2pTfjL1+1Lq+wXotc/LsFpegLDe/zFbhn2+mQhc3Sfv3zqS4/8gKno
	TS4tOgPu0ToyJekxMnU7han1GeR/rYYin7wafVuxNTJmAAgnH4BgVj90yOCMPgGrpAFfXl
	lbtbYaqZZWvGd4taIdRCqpQ9uhxEmTc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594191;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t6lH9wfjMQCTLAhpiJOLiHTl5/cGrnBwdJY0zYi3ZjA=;
	b=2n4niGbhAvmsUqlUOhn6EmZ5es5FvrMzv7wfijCZQGBOkb8Zpp4nou/SPOIBzMW+T1JoHf
	3XG+53K4DyAkCDDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 438801348F;
	Fri, 18 Dec 2026 11:43:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id pZHwDk8cJWuRVgAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 11:43:11 +0000
Message-ID: <7c64c93b-86eb-4572-8744-db6c1a98c32a@suse.de>
Date: Fri, 18 Dec 2026 12:43:11 +0100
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
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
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
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
 <sashiko-outbox-277221@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277221@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -13.29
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On 12/18/26 10:43 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-auth: UAF and double-free of dhchap secret across
>    nvme_auth_stop()
> - [Medium] nvme-auth: unsynchronized stop, key swap, and flush_work() in
>    sysfs stores
> --
> 
> commit 7b673db256fe1133db2269fd05a4a3c248936fbf
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: wait for authentication to finish when changing keys
> 
> This commit moves nvme_auth_stop() after parsing the new secret and adds
> flush_work() after queuing dhchap_auth_work in dhchap_secret_store() and
> dhchap_ctrl_secret_store().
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
> Can calling nvme_auth_stop() between kfree_sensitive(opts->dhchap_secret) and
> the reassignment of opts->dhchap_secret cause a use-after-free?
> 
> nvme_auth_stop() sleeps in cancel_work_sync(&ctrl->dhchap_auth_work) while
> in-flight authentication completes across queues.  No lock protects
> opts->dhchap_secret, so a concurrent sysfs read or write sees the freed
> pointer for that entire window:
> 
> CPU0                               CPU1
> dhchap_secret_store()
>    kfree_sensitive(opts->dhchap_secret)
>    nvme_auth_stop(ctrl)
>      cancel_work_sync(...)  [sleeps]
>                                     dhchap_secret_show()
>                                       sysfs_emit(..., opts->dhchap_secret)
>                                         <-- use-after-free
>    opts->dhchap_secret = dhchap_secret
> 
> A concurrent writer in dhchap_secret_store() can also pass the freed pointer
> to strcmp() and double free it with kfree_sensitive().  The same regression
> exists for opts->dhchap_ctrl_secret in dhchap_ctrl_secret_store().
> 
> Moving nvme_auth_stop() before kfree_sensitive() and synchronizing pointer
> replacement before freeing avoids this.  Later commit "nvme: parse dhchap
> keys during option parsing" removes these fields, but this patch breaks
> bisectability and carries a Fixes tag for stable backports.
> 
That's a bug; the line 'opts->dhchap_secret' should have been deleted.
Fixed in the next version.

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
> 
> [Severity: Medium]
> Does flush_work(&ctrl->dhchap_auth_work) guarantee that re-authentication has
> finished when key stores or other authentication paths run concurrently?
> 
> kernfs only serializes writes per open file descriptor, and no outer lock
> covers nvme_auth_stop(), key replacement, queue_work(), and flush_work()
> across dhchap_secret_store() and dhchap_ctrl_secret_store():
> 
> CPU0                               CPU1
> dhchap_secret_store()
>    queue_work(nvme_wq, ...)
>                                     dhchap_ctrl_secret_store()
>                                       nvme_auth_stop(ctrl)
>                                         cancel_work_sync(...)
>    flush_work(&ctrl->dhchap_auth_work)
>      <-- returns without authenticating
> 
> Because cancel_work_sync() cancels pending work without running it, CPU0 can
> return to userspace before authentication runs on any queue.
> 

While the above race is true, the control flow on CPU1 then continues to
call 'queue_work()' and 'flush_work()'.
So the authentication _does_ continue, and the only issue is that CPU0
will return to userspace while authentication is still ongoing.
But that was the default behaviour prior to this patch, so it's not
a regression.
So this issue is a false positive.

> Two other races can mutate ctrl->host_key or ctrl->ctrl_key during an active
> handshake.  An NVME_SC_AUTH_REQUIRED completion in __nvme_complete_rq() can
> re-queue dhchap_auth_work between nvme_auth_stop() and the key swap.
> 
> Reconnect and TLS paths (nvmf_connect_admin_queue(), nvmf_connect_io_queue(),
> and tls_configured_key_store()) also queue per-queue chap->auth_work directly
> via nvme_auth_negotiate(), which bypasses nvme_auth_stop() altogether.
> 
But that is fine; it merely requeues the dhchap_ctrl_work.
So if it's already pending we're good (as authentication will start
shortly), and if we're requeueing that's fine, too, as the only 
implication is that we'll be running authentication twice.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
