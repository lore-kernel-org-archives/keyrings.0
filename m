Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828728;
	b=hHc97rsgr2HQLTi9SywavgL79S2VyUKveWdn2B2PY/L9QHdrI4SKV9dWyPAVf6ePZryF
	 k9ac8/VkGKQaj7cMgTvxey+byM4FDhl/Lt9VZyh5FJBrXO79HKFY6CZ6RbEfRYBYD7OnN
	 GCEExbBUj+tLzVH9D5r+UTmF8b3e+V7KkaZ7Oa/wWfTTSeapjiQrB6o3eBO2wdIsMC1ub
	 ck7EjEpJ6D3KR0Nmk7JRY5SvKipk5F6HWnqjLBjcyKSXu9iX62GIoOHh6aTL0q152X8g1
	 oZFz8/ZCS8u+g2ads3S5Lfb65X7n0DbThom2USoQasstxoDLNe97uV/6PbCmUTQsEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828728;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=0CYVNZAgt9uYvZzLtCP9/zWVl6GJD8SKY6wr3t7zh7Y=;
	b=hz/cgDh2AED1Tt8F76nS5Oj1ovFMvK10uQYuEViNPd3MxHB52akVZxSE+dg78/PVeKX9
	 Cf0Xz6fwuEDl+BsDkCPmO5tA39aG/fBd/UfNlhLC2yd4sPyA6TtyyLsS07SypJKHbrQ9+
	 yPFTTF6kgaMfaOu1uwq1xPoPv34R5bKeaGmMD1q4H3GoM05uIlvHu/K8vooe8z4X3DiCM
	 3rIKy4UqdJc7YNrlQXu1Qr2XSM5MFCcIMUhrslrj78FWiy+xBDimO96rrhuIyUlWiTQhs
	 00vQhrmk3VsZe4e4xQfg8RIi0ZchVtzWqJ8Fypx8Pe2zBU8vvP3M8pHe8N4pOJ/px3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SCEzJVaT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rFftjJMU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kpyl8Qwb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g4JKiHDV;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C73606A31D
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 15:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SCEzJVaT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rFftjJMU;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kpyl8Qwb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=g4JKiHDV
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1B6E01FBBF;
	Wed,  9 Dec 2026 15:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796828725; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0CYVNZAgt9uYvZzLtCP9/zWVl6GJD8SKY6wr3t7zh7Y=;
	b=SCEzJVaT7D2UE3sN+7Qf3bAa87Ae6GlHwmMwkyqQylfRdLVobj2Mh97J/kYDSv/HEHeuHw
	VaoaCpk33h8n47nARQ1fP0qK9A0oFehu9wG4mRvi2YP24XbJlY43mWXPHnGoLYt9Li+qQW
	xdfU+/f2WYmmQJEC7wLqgtBRj/oNGcc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796828725;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0CYVNZAgt9uYvZzLtCP9/zWVl6GJD8SKY6wr3t7zh7Y=;
	b=rFftjJMUnKZewrqk5DVmbobFUc+BB1oqIbJrgae9eSArgmoWLdznwi2WzImDT2TlZw35qN
	3EBO2NZkoYJ9v0AA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kpyl8Qwb;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=g4JKiHDV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796828724; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0CYVNZAgt9uYvZzLtCP9/zWVl6GJD8SKY6wr3t7zh7Y=;
	b=kpyl8Qwbja3SKRWjLlGTw1TvAryyVfpW71KcVYPx2Y69vgfdVhYSAuJ9noz8PKh91mAgNz
	uXp2mf0c0SVA8564U0cNtN235ZVBmD1MT/s64dGf4XbDJbjZ0AQjBO43ta9sfhFrD4krx3
	xmTihNu1wZx/a1Yqjumg7Asb4iIfEQQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796828724;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0CYVNZAgt9uYvZzLtCP9/zWVl6GJD8SKY6wr3t7zh7Y=;
	b=g4JKiHDVfeVj8XYVrIYyjGMEMIwg9kCH3n2zZT34CdjSOC5VeCoNI3Ja/NN8etLuQ+rAqz
	G5A28njDpkktMiCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B31A4134AB;
	Wed,  9 Dec 2026 15:05:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 95fnGTNuGWvwZgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 15:05:23 +0000
Message-ID: <63e8b4c9-3c94-44f9-8ff1-eab73fc7e0ba@suse.de>
Date: Wed, 9 Dec 2026 16:05:23 +0100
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
Subject: Re: [PATCH v8 15/15] nvmet-auth: do not allow to change
 pre-provisioned keys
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
 <20261208-dhchap-keyring-v4-v8-15-78b559207d47@kernel.org>
 <sashiko-outbox-256543@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256543@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 1B6E01FBBF

On 12/8/26 1:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Critical] nvmet-auth: unbalanced up_read() and unlocked read in
>    dhchap key show
> - [High] nvmet-auth: ERR_PTR dereference via key_serial() in
>    nvmet_auth_update_key()
> - [Medium] nvmet-auth: leak of generated key on -EPERM in
>    nvmet_auth_update_key()
> - [Medium] nvmet-auth: nvmet_auth_update_key() rejects identical
>    pre-provisioned key
> - [Medium] nvme-auth: key refcount leak in nvme_auth_extract_key() on
>    invalid key
> - [Medium] nvmet-auth: nvmet_auth_update_key() blocks replacing dead
>    pre-provisioned keys
> --
> 
> commit a3fd1ec2ca77be695eeb94884122d5543046962d
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvmet-auth: do not allow to change pre-provisioned keys
> 
> This commit adds a force parameter to nvmet_auth_update_key() so that
> replacing or clearing a pre-provisioned DH-HMAC-CHAP key fails with
> -EPERM unless forced by nvmet_auth_clear_key().
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 3ee2b887d4dd3..2a8dcb199aca6 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
> 
> [ ... ]
> 
>> @@ -28,6 +28,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>>   
>>   	if (set_ctrl) {
>>   		if (host->dhchap_ctrl_key) {
>> +			if (!host->dhchap_ctrl_key_generated && !force)
>> +				return -EPERM;
>>   			if (host->dhchap_ctrl_key == new_key_id) {
>>   				if (new_key && new_generated)
>>   					key_revoke(new_key);
> 
> [Severity: Medium]
> Does this early -EPERM return (and the matching host->dhchap_key check
> below) leak new_key when it was newly generated?
> 
> When userspace writes a raw DHHC-1 secret over a pre-provisioned key,
> nvmet_auth_set_key() calls nvme_auth_extract_key() ->
> nvme_dhchap_psk_create() first, which links a new key into nvme_keyring
> with KEY_ALLOC_NOT_IN_QUOTA and no expiry.  Returning -EPERM without
> calling key_revoke(new_key) leaves that key permanently linked in
> nvme_keyring after nvmet_auth_set_key() only calls key_put(key), leaking
> kernel memory and keyring entries until module unload.
> 
Already fixed with previous patches.

> [Severity: Medium]
> Should the host->dhchap_ctrl_key == new_key_id check (and the matching
> host->dhchap_key == new_key_id check below) run before returning -EPERM?
> 
> Right now, writing back the same pre-provisioned key description or serial
> to configfs fails with -EPERM instead of succeeding as a no-op, breaking
> idempotent configfs save/restore and making the identical-key check
> unreachable for pre-provisioned keys.  On the host side,
> dhchap_secret_store() only returns -EPERM when the serial differs.
> 
> [ ... ]
> 
>> @@ -73,8 +77,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>>   
>>   void nvmet_auth_clear_key(struct nvmet_host *host)
>>   {
>> -	nvmet_auth_update_key(host, false, NULL, false);
>> -	nvmet_auth_update_key(host, true, NULL, false);
>> +	nvmet_auth_update_key(host, false, NULL, false, true);
>> +	nvmet_auth_update_key(host, true, NULL, false, true);
>>   }
> 
> [Severity: High]
> Can nvmet_auth_clear_key() trigger an invalid pointer dereference in
> nvmet_auth_update_key() when a pre-provisioned key was already removed from
> the keyring?
> 
> Because struct nvmet_host only stores key_serial_t without pinning the key,
> a pre-provisioned key can be unlinked and garbage-collected before
> nvmet_host_release() calls nvmet_auth_clear_key().  In
> nvmet_auth_update_key() (from commit "nvmet-auth: parse dhchap key from
> configfs attribute"), key_lookup(old_key_id) then returns ERR_PTR(-ENOKEY):
> 
> drivers/nvme/target/auth.c:nvmet_auth_update_key() {
>      ...
> 	key = key_lookup(old_key_id);
> 	if (IS_ERR(key)) {
> 		pr_warn("%s: failed to lookup old %s key %08x\n", __func__,
> 			set_ctrl ? "ctrl" : "host", key_serial(key));
> 		return PTR_ERR(key);
> 	}
>      ...
> }
> 
> key_serial(key) only checks for NULL and dereferences key->serial on the
> error pointer, causing a kernel oops.  Printing old_key_id instead (or
> skipping key_lookup() when generated is false) avoids this.
> 
Fixed with previous patches.

>> @@ -87,7 +91,8 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>>   
>>   	if (!secret || !strlen(secret)) {
>>   		down_write(&nvmet_config_sem);
>> -		ret = nvmet_auth_update_key(host, set_ctrl, NULL, false);
>> +		ret = nvmet_auth_update_key(host, set_ctrl, NULL,
>> +					    false, false);
>>   		up_write(&nvmet_config_sem);
>>   		return ret;
>>   	}
> 
> [Severity: Medium]
> Will passing force = false here (and in the replacement path below) leave
> an nvmet_host stuck if its pre-provisioned key is revoked, expired, or
> unlinked?
> 
> Since nvmet_host does not pin struct key, an externally managed key can
> expire or be revoked or garbage-collected, after which keyctl update fails
> and configfs reports <invalid> or an empty string.  Because
> nvmet_auth_update_key() unconditionally returns -EPERM whenever
> dhchap_key_generated is false, administrators cannot clear or replace the
> dead key via configfs and must unlink the host from all subsystems and
> recreate its configfs directory to recover.
> 
That is by design. pre-provisioned keys will not be removed from 
configfs. But I'll check the return code here.

>> @@ -98,7 +103,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>>   		return PTR_ERR(key);
>>   	}
>>   	down_write(&nvmet_config_sem);
>> -	ret = nvmet_auth_update_key(host, set_ctrl, key, generated);
>> +	ret = nvmet_auth_update_key(host, set_ctrl, key, generated, false);
>>   	up_write(&nvmet_config_sem);
>>   	key_put(key);
>>   	return ret;
> 
> [Severity: Medium]
> Does nvme_auth_extract_key() (called right above this hunk, added in commit
> "nvme-auth: allow to specify the key by key serial") leak a struct key
> reference when a numeric key serial fails validation?
> 
> drivers/nvme/common/auth.c:nvme_auth_extract_key() {
>      ...
> 	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
> 		key = key_lookup(key_serial);
> 		if (!IS_ERR(key)) {
> 			if (!nvme_dhchap_validate_key(key)) {
> 				*generated = false;
> 				return key;
> 			}
> 		}
> 	}
> 	/* Check if @input is a key description */
> 	key = nvme_dhchap_psk_lookup(input);
>      ...
> }
> 
> When key_lookup() finds a non-dhchap or revoked key,
> nvme_dhchap_validate_key() fails and key is overwritten without calling
> key_put(key), preventing that key from ever being freed.
> 
Already fixed with an earlier patch.

> [Severity: Critical]
> Are nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show()
> (added in commit "nvmet-auth: parse dhchap key from configfs attribute")
> missing down_read(&key->sem) before reading the key and calling
> up_read(&key->sem)?
> 
> drivers/nvme/target/configfs.c:nvmet_host_dhchap_key_show() {
>      ...
> 	if (IS_ERR(key)) {
> 		page[0] = '\0';
> 		ret = 0;
> 	} else {
> 		if (nvme_dhchap_validate_key(key))
> 			ret = sprintf(page, "<invalid>\n");
> 		else if (host->dhchap_key_generated) {
> 			ret = key->type->read(key, page, PAGE_SIZE);
>      ...
> 		up_read(&key->sem);
> 		key_put(key);
> 	}
>      ...
> }
> 
> nvme_dhchap_validate_key() acquires and releases key->sem internally, so
> both show callbacks run key->type->read() (which expects key->sem held via
> user_key_payload_locked()) unlocked and then execute an unbalanced
> up_read(&key->sem).  Because both configfs attributes use CONFIGFS_ATTR
> (mode 0644), any unprivileged local user can corrupt key->sem (deadlocking
> later key revocation or host teardown) or race with key updates to trigger
> a use-after-free.
> 
Already fixed with an earlier patch.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
