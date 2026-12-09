Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817170;
	b=HwzJQwgy21iy4GKKoENSlMAChc/S1EyJTLkFHpNWFMzkYSzFnU1h24Lt/iijvLyykJRN
	 Lo2L8v29DT1p4b7bz8PY1C+AjeNTr713eFLevfAwwmHBsnT9NoPHQ7NsSNptqOEls4hBD
	 YDyAhin9OcWEInJo1NrgNbdPZln837a+L0hvXlqVXLiadFUaXhfEv9EskA6/FnAQSHAaq
	 zDZ/H/wNjkAoqTCLeUvN97MLxoZWvArQ/9ZUchl7kTMY7yStA21wtHcwOLzpULIEHnt2N
	 Wh+vznIMbxBTofCT6rNEm0EgMMTpTwERmpj8zJn+gmZSquwhwo1Ycphf++rTK5i7Fnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817170;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=Dup+kvrnBXtvEgHpaBe6DNQpnU4ZcSOhJwmPWv8owWc=;
	b=GJShVL7P4+HC+RI9chQioYYEKxv/WNGTK5zj5iEFwoIzuXS7rWxPiYoYuI3ViuDA9i+z
	 mx1dPz9nljFDf/R0EJTQ8Y5YombGN8OesEbipMpQzsg0lGPyhgmdXbf9MH5sBLorCsI1Y
	 D8FM3TnCVWJESWGwE8mhyRAq0N4iJv+gcq/fEvGo9NPPb4I+l1xMptxRD4hrziTiFWWww
	 5knk3Vuk6W+oWM294Robwuf7/yj5nHli1snGBdInADUBO8SrcDoGG1EABCdDYvQaDV0Ai
	 +1C0YkG11ErALMUz24LqOTcqF8jSl/R9E0NAhaGQZFUQS+eF9Pw+JPNEsDrA7FWPOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JmNJqE7k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dfaYuZxK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JmNJqE7k;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dfaYuZxK;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE234606A31D
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 11:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE234606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JmNJqE7k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dfaYuZxK;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JmNJqE7k;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dfaYuZxK
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7578521F1C;
	Wed,  9 Dec 2026 11:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796817167; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dup+kvrnBXtvEgHpaBe6DNQpnU4ZcSOhJwmPWv8owWc=;
	b=JmNJqE7kMQnJNKulWgcJ3/duPJXeUk4LKD28dZrjGEJcJAfj1S1PUKVGUYWi7fgiVqZb1u
	GWuaD+0LusBwM21ZzXSjDLlxpk9p+nVPdOT9zmtc3a6LVl/z3rA/2bnQCFrjGtRdlbe1ps
	RIn97oyNTUNYC3XWXrYZUHjiKRYsU2I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796817167;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dup+kvrnBXtvEgHpaBe6DNQpnU4ZcSOhJwmPWv8owWc=;
	b=dfaYuZxKGB9qyjBA75iWfMUxCUdwIc2TkJ/4uzHTHcWOD39RtWuAvUw4DWi5cvOPfeEAZb
	lT0ugd7+nPxeaAAA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=JmNJqE7k;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=dfaYuZxK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796817167; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dup+kvrnBXtvEgHpaBe6DNQpnU4ZcSOhJwmPWv8owWc=;
	b=JmNJqE7kMQnJNKulWgcJ3/duPJXeUk4LKD28dZrjGEJcJAfj1S1PUKVGUYWi7fgiVqZb1u
	GWuaD+0LusBwM21ZzXSjDLlxpk9p+nVPdOT9zmtc3a6LVl/z3rA/2bnQCFrjGtRdlbe1ps
	RIn97oyNTUNYC3XWXrYZUHjiKRYsU2I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796817167;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dup+kvrnBXtvEgHpaBe6DNQpnU4ZcSOhJwmPWv8owWc=;
	b=dfaYuZxKGB9qyjBA75iWfMUxCUdwIc2TkJ/4uzHTHcWOD39RtWuAvUw4DWi5cvOPfeEAZb
	lT0ugd7+nPxeaAAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E951D134C6;
	Wed,  9 Dec 2026 11:52:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0n46LQ5BGWsRGAAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 11:52:46 +0000
Message-ID: <e8177996-3fb8-4746-a099-4d95be177f2e@suse.de>
Date: Wed, 9 Dec 2026 12:52:46 +0100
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
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
 <sashiko-outbox-256491@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256491@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7578521F1C
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-5.10 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_SPAM(5.10)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	R_DKIM_ALLOW(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email]
X-Spam-Score: -5.10

On 12/8/26 1:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] nvme: nvme_auth_init_ctrl() discards ctrl_key validation
>    error code
> - [Medium] nvme: plaintext DH-HMAC-CHAP secrets logged via pr_debug()
> - [Low] nvme: inaccurate ABI metadata and missing output format in
>    sysfs-nvme
> - [Low] nvme: nvme_dhchap_validate_key() stub returns 0 when disabled
> - [Low] nvme: data race on ctrl->host_key and ctrl->ctrl_key in sysfs
>    store
> --
> 
> commit 3b93f80dfb65899cceb2f672224717a73f017b0a
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme: parse dhchap keys during option parsing
> 
> This commit parses DH-HMAC-CHAP secrets into keyring keys during fabrics
> option parsing, storing key serials in struct nvmf_ctrl_options instead of
> the plaintext secrets.  It also adds dhchap_key and dhchap_ctrl_key sysfs
> attributes to expose those key serials.
> 
>> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
>> index 1826df9161d24..725499309ab4d 100644
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -166,7 +166,9 @@ Description:
>>   		sqsize: Shows the submission queue size for this controller.
>>   
>>   What:		/sys/class/nvme/nvmeX/dhchap_secret
>> +What:		/sys/class/nvme/nvmeX/dhchap_key
>>   What:		/sys/class/nvme/nvmeX/dhchap_ctrl_secret
>> +What:		/sys/class/nvme/nvmeX/dhchap_ctrl_key
>>   Date:		June 2022
>>   KernelVersion:	6.0
>>   Contact:	Hannes Reinecke <hare@suse.de>
>> @@ -176,10 +178,18 @@ Description:
>>   		Writing must use the "DHHC-1:" key format and triggers
>>   		re-authentication.
>>   
>> +		dhchap_key: Shows the key serial of the key containing
>> +		the DH-HMAC-CHAP secret for this controller.
>> +		Reading returns "none" if not set.
>> +
>>   		dhchap_ctrl_secret: Shows or sets the controller
>>   		DH-HMAC-CHAP secret for bidirectional authentication.
>>   		Same format as dhchap_secret.
>>   
>> +		dhchap_ctrl_key: Shows the key serial of the key containing
>> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
>> +		Reading returns "none" if not set.
>> +
>>   		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>>   		for fabrics controllers.
> 
> [Severity: Low]
> Should dhchap_key and dhchap_ctrl_key have their own stanza with the current
> Date and KernelVersion instead of sharing the June 2022 / 6.0 stanza?
> 
> Also, the descriptions omit the 8-digit hex format (%08x) used for the key
> serials, and none of the four entries document the "<invalidated>" output
> emitted when key_validate() fails.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
>> index 16adcda9a951a..02eaf947b1492 100644
>> --- a/drivers/nvme/host/auth.c
>> +++ b/drivers/nvme/host/auth.c
> 
> [ ... ]
> 
>> +	if (ctrl->opts->dhchap_ctrl_key) {
>> +		ctrl_key = key_lookup(ctrl->opts->dhchap_ctrl_key);
>> +		if (IS_ERR(ctrl_key)) {
>> +			pr_warn("dhchap ctrl key %08x not present\n",
>> +				ctrl->opts->dhchap_ctrl_key);
>> +			key_put(host_key);
>> +			return PTR_ERR(ctrl_key);
>> +		}
>> +		ret = nvme_dhchap_validate_key(ctrl_key);
>> +		if (ret) {
>> +			pr_warn("dhchap ctrl key %08x invalid\n",
>> +				key_serial(ctrl_key));
>> +			key_put(ctrl_key);
>> +			key_put(host_key);
>> +			return -EKEYREVOKED;
>> +		}
>>   	}
> 
> [Severity: Medium]
> Should this return ret instead of hardcoding -EKEYREVOKED?
> 
> nvme_dhchap_validate_key() can return -ENOKEY, -EKEYEXPIRED, or
> -EKEYREJECTED in addition to -EKEYREVOKED, so discarding ret misreports
> wrong-type or expired controller keys (unlike the host_key check right
> above, which returns ret).
> 
Fixed with the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
>> index 1f732ea2fd0c8..fdf0473ed2560 100644
>> --- a/drivers/nvme/host/fabrics.c
>> +++ b/drivers/nvme/host/fabrics.c
> 
> [ ... ]
> 
>> +	if (host_secret) {
>> +#ifdef CONFIG_NVME_HOST_AUTH
>> +		pr_debug("lookup dhchap host secret '%s'\n", host_secret);
>> +		key = nvme_auth_extract_key(host_secret, strlen(host_secret));
>> +		if (IS_ERR(key)) {
>> +			ret = PTR_ERR(key);
>> +			goto out;
>> +		}
>> +		pr_debug("using dhchap host key %08x\n", key_serial(key));
>> +		opts->dhchap_key = key_serial(key);
>> +		key_put(key);
>> +#endif
>> +	}
>> +	if (ctrl_secret) {
>> +#ifdef CONFIG_NVME_HOST_AUTH
>> +		if (!opts->dhchap_key) {
>> +			ret = -EINVAL;
>> +			goto out;
>> +		}
>> +		pr_debug("lookup dhchap ctrl secret '%s'\n", ctrl_secret);
>> +		key = nvme_auth_extract_key(ctrl_secret, strlen(ctrl_secret));
>> +		if (IS_ERR(key)) {
>> +			ret = PTR_ERR(key);
>> +			goto out;
>> +		}
>> +		pr_debug("using dhchap ctrl key %08x\n", key_serial(key));
>> +		opts->dhchap_ctrl_key = key_serial(key);
>> +		key_put(key);
>> +#endif
>> +	}
> 
> [Severity: Medium]
> Can these two pr_debug() calls leak the plaintext DH-HMAC-CHAP host and
> controller secrets into the kernel log?
> 
> With dynamic debug enabled on nvme_fabrics, the raw pre-shared secrets are
> written to dmesg on every controller connection, where unprivileged local
> users (when kernel.dmesg_restrict is 0) or log collectors can read them.
> The following pr_debug() lines already log the key serials safely.
> 
Removed the debug prints for the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index f42639bdd0bf5..1dcf1bcb5d4c8 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
> 
> [ ... ]
> 
>>   static ssize_t dhchap_secret_store(struct device *dev,
>>   		struct device_attribute *attr, const char *buf, size_t count)
>>   {
>>   	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> -	struct nvmf_ctrl_options *opts = ctrl->opts;
>> +	struct key *key, *old_key;
>>   	char *dhchap_secret;
>> +	size_t len;
>>   
>> -	if (!ctrl->opts->dhchap_secret)
>> -		return -EINVAL;
>> -	if (count < 7)
>> +	if (!ctrl->host_key || !count)
>>   		return -EINVAL;
> 
> [ ... ]
> 
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	old_key = ctrl->host_key;
>> +	if (old_key && key_serial(old_key) == key_serial(key)) {
>> +		dev_warn(ctrl->device, "using existing key %08x\n",
>> +			 key_serial(old_key));
>> +		key_revoke(key);
>> +		old_key = key;
>> +	} else {
>> +		ctrl->host_key = key;
>> +	}
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> 
> [ ... ]
> 
>>   static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>>   		struct device_attribute *attr, const char *buf, size_t count)
>>   {
>>   	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> -	struct nvmf_ctrl_options *opts = ctrl->opts;
>> +	struct key *key, *old_key;
>>   	char *dhchap_secret;
>> +	size_t len;
>>   
>> -	if (!ctrl->opts->dhchap_ctrl_secret)
>> -		return -EINVAL;
>> -	if (count < 7)
>> -		return -EINVAL;
>> -	if (memcmp(buf, "DHHC-1:", 7))
>> +	if (!ctrl->ctrl_key || !count)
>>   		return -EINVAL;
> 
> [ ... ]
> 
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	old_key = ctrl->ctrl_key;
>> +	if (old_key && key_serial(old_key) == key_serial(key)) {
>> +		dev_warn(ctrl->device, "using existing ctrl key %08x\n",
>> +			 key_serial(old_key));
>> +		old_key = key;
>> +	} else {
>> +		dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
>> +				key_serial(old_key));
>> +		key_revoke(old_key);
>> +		ctrl->ctrl_key = key;
>> +	}
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> 
> [Severity: Low]
> Can concurrent writes to dhchap_secret or dhchap_ctrl_secret from separate
> open file descriptors cause a data race on ctrl->host_key and ctrl->ctrl_key?
> 
> kernfs only serializes writes per open file, so one writer can read
> ctrl->host_key or ctrl->ctrl_key unlocked at entry while another updates it
> under ctrl->dhchap_auth_mutex, triggering KCSAN reports.  Checking the
> immutable ctrl->opts->dhchap_key and ctrl->opts->dhchap_ctrl_key instead
> (or moving the check under dhchap_auth_mutex) avoids the race.
> 
Fixed with the next version.

> [ ... ]
> 
>> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
>> index 388200a8608db..caf652af13e69 100644
>> --- a/include/linux/nvme-keyring.h
>> +++ b/include/linux/nvme-keyring.h
> 
> [ ... ]
> 
>> @@ -37,6 +38,10 @@ static inline u8 nvme_dhchap_psk_hash(struct key *key)
>>   {
>>   	return 0;
>>   }
>> +static inline int nvme_dhchap_validate_key(struct key *key)
>> +{
>> +	return 0;
>> +}
>>   #endif
> 
> [Severity: Low]
> Should this stub fail closed by returning -EKEYREJECTED (or -EOPNOTSUPP)
> instead of 0?
> 
> Returning 0 indicates that key passed validation, which would cause any
> caller built without CONFIG_NVME_KEYTYPE_DHCHAP to accept NULL, revoked, or
> wrong-type keys.  The sibling nvme_tls_psk_validate_key() stub in this
> header returns -EKEYREJECTED.
> 
Fixed with the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
