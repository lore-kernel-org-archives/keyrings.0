Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435287;
	b=uCHeQkrgDQrwrE7DG9qLo96ODkHo7v86zYSEl5XddsBu/OKSYiWb9Ot2y8kMaFwa5BxX
	 FKcc+6CKDjh9DV++GnSpwz3VeqXtAS9N8MVsBgNojAl+Gnw5uOKg95yXzqdw4P1pgbKSZ
	 CJLryzXnLLKOTflZIunxrq8Z81SJCf8JhJbPolX7/YKQotGpgBXQ3UD6/bz4g8xsviXjy
	 y0E1LB0oiOlJFd49gFvtyZSfuGlc20juhsUJZwtOahLa3P65jA/38wveBTVQF77IDzVHT
	 DrswZokdMmOA0B/9hBDpLrSTk2EA1B607LEpPAF/4c3Gy54mYMO1VBKG1JEUZRLPn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435287;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=nk9evlYV3hbdxJbS7gREh1vwC+KwiwQu0HABykPM/Vg=;
	b=prpK1xQu4S8c+IVw7ZPDrlPqlmCCmV1LUWU8dlSorWzMSE0lMEckqlggvSY/f1hjpQQN
	 Iyc6oftMzhRJT0W1qlHEeVt0GV2DOK3dyDyLFuHDG9yGgGdtmRM6RAttYLtZtLoi5WwdQ
	 Qmwrsl33FM2F1NOjg7BZu4ZEhxfD2D81cjHOfDC3kMoHCvdri3XqK8+2YkpPvnwkDY70a
	 Hh3TkOzg93lU4Fjxbn8rcV73WGnTYagOMGDIhZ4icCHZT0jmloH/ZyPN9+FQamxSP+t4J
	 XgvkDpZgRxwtX3437mWk2yLfZCFN/2vfne9ZyL6iw4pz4GMb0lFDs9KzbgsGgfBqd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ubZMQ55A;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VgIlND4c;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ubZMQ55A;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VgIlND4c;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C09B606A322
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 15:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C09B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ubZMQ55A;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VgIlND4c;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ubZMQ55A;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VgIlND4c
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 19A9521F06;
	Wed, 16 Dec 2026 15:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435284; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nk9evlYV3hbdxJbS7gREh1vwC+KwiwQu0HABykPM/Vg=;
	b=ubZMQ55AXShnNrIVvanasYZ67/uyB5SeEWC8XvrBewYYzX14hEO0Za2HuUMBNk7FBd0H0R
	B1/v8sqeQVKDcxtToGdBqdXX3fCzzSrHPwOW0glUIEbx/JkHNrm1bmAO1xNaQQtkefYW3U
	WaJpAdPKwYTW57uW7XlbYiXhnucYWO4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435284;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nk9evlYV3hbdxJbS7gREh1vwC+KwiwQu0HABykPM/Vg=;
	b=VgIlND4cl5dMpmxs5SBA8OGJ5HKM8VG01YHIOPeRnf7SpBYnHK66kH8CmneAzvCt8sSaAV
	twoc6yr8aksS16Dg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ubZMQ55A;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=VgIlND4c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797435284; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nk9evlYV3hbdxJbS7gREh1vwC+KwiwQu0HABykPM/Vg=;
	b=ubZMQ55AXShnNrIVvanasYZ67/uyB5SeEWC8XvrBewYYzX14hEO0Za2HuUMBNk7FBd0H0R
	B1/v8sqeQVKDcxtToGdBqdXX3fCzzSrHPwOW0glUIEbx/JkHNrm1bmAO1xNaQQtkefYW3U
	WaJpAdPKwYTW57uW7XlbYiXhnucYWO4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797435284;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nk9evlYV3hbdxJbS7gREh1vwC+KwiwQu0HABykPM/Vg=;
	b=VgIlND4cl5dMpmxs5SBA8OGJ5HKM8VG01YHIOPeRnf7SpBYnHK66kH8CmneAzvCt8sSaAV
	twoc6yr8aksS16Dg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B26DD13408;
	Wed, 16 Dec 2026 15:34:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AJCLJpOvImtEaAAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 15:34:43 +0000
Message-ID: <53816b09-7bd6-4f48-b476-c5acb7f1d13f@suse.de>
Date: Wed, 16 Dec 2026 16:34:43 +0100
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
Subject: Re: [PATCH v9 11/11] nvme-auth: distinguish between generated and
 pre-provisioned keys
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org,
 Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-11-6fa48550137d@kernel.org>
 <sashiko-outbox-273015@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273015@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[18];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.infradead.org,vger.kernel.org,gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.00
X-Spam-Level: 
X-Rspamd-Queue-Id: 19A9521F06
X-Spam-Flag: NO

On 12/16/26 1:31 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] nvme-fabrics: kxchap key options missing from NVMF_ALLOWED_OPTS
> - [High] nvme-auth: NULL ctrl->opts deref in nvme_auth_clear_key()
> - [High] nvme-fabrics: wrong keyring validation and uninit ret in
>    keytype_psk
> - [High] nvmet-auth: cross-queue UAF on ctrl keys in nvmet_setup_auth()
> - [Medium] nvme-auth: hex output vs base-0 parsing mismatch in kxchap
>    sysfs handlers
> - [Medium] nvme-auth: leak of dhchap_secret buffer on -EPERM in sysfs
>    store handlers
> - [Medium] nvmet-auth: key invalidation breaks active auth,
>    contradicting commit log
> - [Medium] nvmet: format %ld mismatch for 32-bit key_serial_t in
>    configfs show
> - [Medium] nvme-fabrics: unguarded nvme_dhchap_lookup_key() call in
>    nvmf_parse_options()
> - [Medium] nvme: dhchap_secret_show() emits undocumented bare hex key
>    serials
> - [Low] nvme-auth: nvme_auth_init_ctrl() discards ctrl_key validation
>    error
> - [Low] nvme: ABI docs and commit message omit pre-provisioned key
>    serial format
> --
> 
> commit bf1d5d402797fd49f3b7df31a0587b9178d1b19c
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: distinguish between generated and pre-provisioned keys
> 
> This commit tracks whether DH-HMAC-CHAP keys were auto-generated or
> pre-provisioned so only generated keys are invalidated on replacement or
> teardown, and adds kxchap_host_key and kxchap_ctrl_key connect options
> and writable sysfs attributes for rotating pre-provisioned keys.
> 
>> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
>> index 764c181ba2c67..fa09d249400da 100644
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -191,12 +191,16 @@ Contact:	Hannes Reinecke <hare@suse.de>
>>   Description:
>>   		kxchap_host_key: Shows the key serial of the key containing
>>   		the DH-HMAC-CHAP secret for this controller.
>> -		Reading returns "none" if not set or an error code
>> -		if the key is invalidated.
>> +		Reading returns an empty string if not set or an error
>> +		if the key is invalid. Writing the key serial of
>> +		a pre-provisioned key triggers re-authentication with
>> +		the current key contents; this allows to rotate a
>> +		pre-provisioned key by updating the key contents.
>> +		Writing is not permitted for generated keys.
>>   
>>   		kxchap_ctrl_key: Shows the key serial of the key containing
>>   		the DH-HMAC-CHAP controller secret for bidirectional authentication.
>> -		Same format as dhchap_key.
>> +		Same format as kxchap_host_key.
> 
> [Severity: Low]
> Should the ABI documentation and commit message also cover the new key
> serial format across all affected attributes?
> 
> This entry does not specify the key serial format for kxchap_host_key and
> kxchap_ctrl_key, and the adjacent dhchap_secret / dhchap_ctrl_secret entry
> in Documentation/ABI/stable/sysfs-nvme is not updated for returning a hex
> key serial on read or -EPERM on write for pre-provisioned keys.  Similarly,
> Documentation/ABI/stable/configfs-nvmet still states that dhchap_key and
> dhchap_ctrl_key accept a "DHHC-1:" string, without documenting numeric key
> serials on write or serial read-back, and the commit message omits these
> user-visible read-back changes.
> 
Already fixed with earlier patches.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
>> index 4ade36dbfacc5..bc8ec4a5f6de8 100644
>> --- a/drivers/nvme/host/auth.c
>> +++ b/drivers/nvme/host/auth.c
>> @@ -1027,15 +1027,30 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
>>   static void nvme_auth_clear_key(struct nvme_ctrl *ctrl, bool is_ctrl)
>>   {
>>   	struct key *key;
>> +	key_serial_t key_id;
>> +	bool generated;
>>   
>>   	if (is_ctrl) {
>> +		key_id = key_serial(ctrl->opts->dhchap_ctrl_key);
>>   		key = ctrl->ctrl_key;
>>   		ctrl->ctrl_key = NULL;
>> +		generated = ctrl->ctrl_key_generated;
>> +		ctrl->ctrl_key_generated = false;
>>   	} else {
>> +		key_id = key_serial(ctrl->opts->dhchap_key);
>>   		key = ctrl->host_key;
>>   		ctrl->host_key = NULL;
>> +		generated = ctrl->host_key_generated;
>> +		ctrl->host_key_generated = false;
>>   	}
> 
> [Severity: High]
> Can this dereference a NULL ctrl->opts on non-fabrics controllers?
> 
> nvme_free_ctrl() unconditionally calls nvme_auth_free() ->
> nvme_auth_clear_host_key() and nvme_auth_clear_ctrl_key() for every
> controller.  On PCIe controllers ctrl->opts is NULL (as guarded in
> nvme_auth_init_ctrl()), so freeing a PCIe controller with
> CONFIG_NVME_HOST_AUTH enabled triggers an immediate NULL pointer
> dereference.
> 
Fixed with the next version.

> [ ... ]
> 
>> @@ -1085,6 +1102,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>>   				key_serial(ctrl->opts->dhchap_ctrl_key));
>>   			return -EKEYREVOKED;
>>   		}
>> +		ctrl_key_generated = ctrl->opts->dhchap_ctrl_key_generated;
>>   	}
> 
> [Severity: Low]
> Should the error path just above return ret instead of -EKEYREVOKED?
> 
> Commit "nvme: parse dhchap keys during option parsing" discarded ret from
> nvme_dhchap_validate_key(ctrl_key), masking other validation errors such as
> -EKEYEXPIRED or -EKEYREJECTED, unlike the host_key check right above it.
> 
>> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
>> index 5ea9079cf4361..f3007341f7a1f 100644
>> --- a/drivers/nvme/host/fabrics.c
>> +++ b/drivers/nvme/host/fabrics.c
>> @@ -716,6 +716,8 @@ static const match_table_t opt_tokens = {
>>   #ifdef CONFIG_NVME_HOST_AUTH
>>   	{ NVMF_OPT_DHCHAP_SECRET,	"dhchap_secret=%s"	},
>>   	{ NVMF_OPT_DHCHAP_CTRL_SECRET,	"dhchap_ctrl_secret=%s"	},
>> +	{ NVMF_OPT_KXCHAP_HOST_KEY,	"kxchap_host_key=%d"	},
>> +	{ NVMF_OPT_KXCHAP_CTRL_KEY,	"kxchap_ctrl_key=%d"	},
>>   #endif
> 
> [Severity: High]
> Are NVMF_OPT_KXCHAP_HOST_KEY and NVMF_OPT_KXCHAP_CTRL_KEY missing from
> NVMF_ALLOWED_OPTS?
> 
> nvmf_create_ctrl() validates opts->mask against NVMF_ALLOWED_OPTS |
> ops->allowed_opts | ops->required_opts, and neither NVMF_ALLOWED_OPTS nor
> any fabrics transport driver includes these two bits.  Every connect using
> kxchap_host_key= or kxchap_ctrl_key= is therefore rejected with -EINVAL.
> 
Fixed up opts mask.

> [ ... ]
> 
>> @@ -1097,30 +1116,70 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>>   		goto out;
>>   	}
>>   
>> -	if (host_secret) {
>> +	if (kxchap_host_key_id > 0) {
>> +		if (host_secret) {
>> +			pr_warn("cannot specify both 'dhchap_secret' and 'kxchap_host_key'\n");
>> +			ret = -EINVAL;
>> +			goto out;
>> +		}
>> +		key = nvme_dhchap_lookup_key(kxchap_host_key_id);
> 
> [Severity: Medium]
> Can these unguarded calls to nvme_dhchap_lookup_key() (here and for
> kxchap_ctrl_key_id below) cause a vmlinux link failure when
> CONFIG_NVME_FABRICS=y, CONFIG_NVME_HOST_AUTH=n, CONFIG_NVME_TARGET=m, and
> CONFIG_NVME_TARGET_AUTH=y?
> 
> Because the NVMF_OPT_KXCHAP_* switch cases pass the key IDs to external
> match_int(), the compiler cannot eliminate the nvme_dhchap_lookup_key()
> calls when CONFIG_NVME_HOST_AUTH=n.  In that configuration
> CONFIG_NVME_KEYTYPE_DHCHAP is selected as m, so IS_ENABLED() in
> include/linux/nvme-keyring.h exposes the extern prototype to built-in
> fabrics.o while the symbol lives in nvme-keytype-dhchap.ko.  Guarding the
> switch cases and lookup blocks with #ifdef CONFIG_NVME_HOST_AUTH (matching
> opt_tokens and nvme_dhchap_psk_create()) avoids the link error.
> 
Fixed with the next version.

> [Severity: High]
> Also in nvmf_parse_options(), does NVMF_OPT_KEYRING break custom TLS
> keyrings after commits "nvme-keyring: drop nvme_tls_psk_revoked()" and
> "nvme-common: Separate out keytype 'psk'"?
> 
> NVMF_OPT_KEYRING calls nvmf_parse_key(), which validates the key via
> nvme_tls_psk_validate_key():
> 
Already fixed with earlier patches.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 15abc7fcecf9d..062c26fee5f76 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
>> @@ -833,11 +833,15 @@ static ssize_t dhchap_secret_show(struct device *dev,
>>   	down_read(&key->sem);
>>   	ret = nvme_dhchap_validate_key(key);
>>   	if (!ret) {
>> -		count = key->type->read(key, buf, PAGE_SIZE);
>> -		if (count > 0) {
>> -			buf[count] = '\n';
>> -			count++;
>> -		}
>> +		if (ctrl->host_key_generated) {
>> +			count = key->type->read(key, buf, PAGE_SIZE);
>> +			if (count > 0) {
>> +				buf[count] = '\n';
>> +				count++;
>> +			}
>> +		} else
>> +			count = sysfs_emit(buf, "%08x\n",
>> +					   key_serial(key));
>>   	}
> 
> [Severity: Medium]
> As reported by Martin Belanger on v7 [1], should dhchap_secret_show() (and
> dhchap_ctrl_secret_show()) emit a bare hex key serial for pre-provisioned
> keys?
> 
> Userspace such as libnvme reads dhchap_secret and passes the value back to
> dhchap_secret= on reconnect, which calls nvme_dhchap_psk_preparse() and
> rejects anything without the "DHHC-1:" prefix with -EINVAL; bare %08x hex
> is also rejected or misparsed by base-0 kxchap_host_key=.  The host already
> exposes dedicated kxchap_host_key and kxchap_ctrl_key attributes for key
> serials.
> 
That was a design choice for pre-populated keys. We should not expose 
the key data for pre=populated keys, so the 'dhchap_key' and 
'dhchap_ctrl_key' should not use the default ->read() function.
And writing to these attributes should fail for pre-populated keys, too.
So these errors need to be handled in userspace.

> [ ... ]
> 
>> @@ -868,6 +873,15 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   	}
>>   	mutex_lock(&ctrl->dhchap_auth_mutex);
>>   	old_key = ctrl->host_key;
>> +	/* Pre-populated keys have to be changed via 'kxchap_key' */
>> +	if (!ctrl->host_key_generated) {
>> +		dev_warn(ctrl->device, "cannot change pre-populated host key %08x\n",
>> +			 key_serial(old_key));
>> +		key_invalidate(key);
>> +		key_put(key);
>> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +		return -EPERM;
>> +	}
> 
> [Severity: Medium]
> Does this -EPERM return leak dhchap_secret without calling
> kfree_sensitive(dhchap_secret)?
> 
> The same leak happens in dhchap_ctrl_secret_store() when
> !ctrl->ctrl_key_generated, leaving the unzeroed plaintext secret buffer in
> kernel heap memory on every rejected write.
> 
Correct. Will be fixed with the next version.

> [ ... ]
> 
>> @@ -994,7 +1023,55 @@ static ssize_t kxchap_host_key_show(struct device *dev,
>>   	mutex_unlock(&ctrl->dhchap_auth_mutex);
>>   	return ret < 0 ? ret : count;
>>   }
>> -static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
>> +
>> +static ssize_t kxchap_host_key_store(struct device *dev,
>> +		struct device_attribute *attr, const char *buf, size_t count)
>> +{
>> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> +	struct key *old_key;
>> +	key_serial_t key_id;
>> +	int ret;
>> +
>> +	if (!ctrl->opts->dhchap_key || !count)
>> +		return -EINVAL;
>> +
>> +	ret = kstrtos32(buf, 0, &key_id);
>> +	if (ret)
>> +		return ret;
> 
> [Severity: Medium]
> Does the format mismatch between kxchap_host_key_show() and
> kxchap_host_key_store() break read-and-write round-tripping for most key
> serials?
> 
> kxchap_host_key_show() emits unprefixed zero-padded hex ("%08x\n"), while
> kstrtos32(buf, 0, &key_id) uses base 0, which treats a leading 0 as octal
> and rejects hex digits a-f with -EINVAL (or parses a different value and
> fails with -EBUSY).  The same mismatch occurs in kxchap_ctrl_key_show() and
> kxchap_ctrl_key_store().
> 
Fixed by displaying a '0x' prefix for the _show() functions.

>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 6339ac3731ced..64f65b951cc18 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
>> @@ -40,10 +47,20 @@ static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>>   	if (old_key) {
>> -		pr_debug("%s: invalidated %s key %08x\n", __func__,
>> -			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
>> -		key_invalidate(old_key);
>> +		/*
>> +		 * Generated keys are private to this host and can be
>> +		 * invalidated; pre-provisioned keys must not be modified,
>> +		 * we just drop our reference.
>> +		 */
>> +		if (old_generated) {
>> +			pr_debug("%s: invalidate %s key %08x\n", __func__,
>> +				 set_ctrl ? "ctrl" : "host",
>> +				 key_serial(old_key));
>> +			key_invalidate(old_key);
>> +		}
>>   		key_put(old_key);
>>   	}
>>   }
> 
> [Severity: Medium]
> Does calling key_invalidate(old_key) here abort currently running
> authentications, contradicting the commit message?
> 
> nvmet_setup_auth() only takes a reference via key_get() without caching the
> payload, and nvmet_auth_host_hash() (REPLY) and nvmet_auth_ctrl_hash()
> (SUCCESS1) later call nvme_auth_transform_key(), which calls
> key_validate(key) and returns -ENOKEY once KEY_FLAG_INVALIDATED is set.
> Replacing a generated key in configfs therefore fails any in-progress
> authentication and subsequent I/O queue authentications on active
> controllers.
> 
Replaced the 'key_validate()' check with 'key_is_positive()'.

> [ ... ]
> 
>> @@ -194,6 +217,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
>>   
>>   	if (!host->dhchap_key) {
>>   		pr_debug("No authentication provided\n");
>> +		key_put(ctrl->host_key);
>> +		ctrl->host_key = NULL;
>> +		key_put(ctrl->ctrl_key);
>> +		ctrl->ctrl_key = NULL;
>>   		goto out_unlock;
>>   	}
> 
> [Severity: High]
> Can dropping ctrl->host_key and ctrl->ctrl_key here cause a cross-queue
> use-after-free while an I/O queue is authenticating?
> 
> CPU0 (admin queue, sq0)           CPU1 (I/O queue, sqN)
> nvmet_execute_auth_send()         nvmet_execute_auth_send()
>    mutex_lock(&sq0->auth_lock)       mutex_lock(&sqN->auth_lock)
>    nvmet_setup_auth(...)             nvmet_auth_reply()
>      down_read(&nvmet_config_sem)      nvmet_auth_host_hash()
>      key_put(ctrl->host_key)             nvme_auth_transform_key(...)
>      ctrl->host_key = NULL                 down_read(&key->sem)
>      (key GC frees struct key)               <-- use-after-free
> 
> sq0 and sqN only hold their own per-SQ auth_lock, and nvmet_auth_host_hash()
> passes bare ctrl->host_key without taking a reference or a shared
> controller lock.  Once an admin clears host->dhchap_key in configfs so ctrl
> holds the final reference, a remote peer sending AUTH_SEND NEGOTIATE on sq0
> concurrently with AUTH_SEND REPLY on sqN can trigger a use-after-free on
> key->sem; the same race applies to ctrl->ctrl_key in nvmet_auth_ctrl_hash()
> and to the key replacement path later in nvmet_setup_auth().
> 
That will be a protocol error. Sending an AUTH_SEND_NEGOTIATE on sq0 
starts a new authentication, so authentication on sqN should have 
finished by then.
But that is a good point; we should take a key reference per queue to
avoid similar issues.

>> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
>> index 01a7e3bc87881..4c9fecb8082d4 100644
>> --- a/drivers/nvme/target/configfs.c
>> +++ b/drivers/nvme/target/configfs.c
>> @@ -2248,11 +2248,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>>   	down_read(&key->sem);
>>   	ret = nvme_dhchap_validate_key(key);
>>   	if (!ret) {
>> -		ret = key->type->read(key, page, PAGE_SIZE);
>> -		if (ret > 0) {
>> -			page[ret] = '\n';
>> -			ret++;
>> -		}
>> +		if (host->dhchap_key_generated) {
>> +			ret = key->type->read(key, page, PAGE_SIZE);
>> +			if (ret > 0) {
>> +				page[ret] = '\n';
>> +				ret++;
>> +			}
>> +		} else
>> +			ret = scnprintf(page, PAGE_SIZE,
>> +					"%ld\n", key_serial(key));
>>   	}
> 
> [Severity: Medium]
> Should "%ld\n" be "%d\n" here and in nvmet_host_dhchap_ctrl_key_show()?
> 
> key_serial_t is a 32-bit int32_t, so passing key_serial(key) to "%ld\n"
> triggers a -Wformat warning (breaking 64-bit builds with CONFIG_WERROR=y)
> and undefined behavior at runtime.  Note also that emitting decimal on
> target configfs while emitting unprefixed hex on host sysfs is inconsistent
> across host and target.
> 
> [1] https://lore.kernel.org/r/17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com
> 
Fixed for the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
