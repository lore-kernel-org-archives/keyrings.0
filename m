Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823676;
	b=PFYmAY5HDQBCrznDMlnsRP08IGnnum9rg5zpP/IKjkUtQv5wKjUUzFh+T9Xqrs2xUpoJ
	 xQzLoCguw2LtHf15V2SLLQ9pNnqYrDOfNiECHnZV9H8bTVikxLybezSfLiavVW1EfhuHj
	 REI9wTjNi1nI+g9/cnVSf826nOvwjw56neX6faSI+emZV/ICIVd4HfcQB2+DvF516BeGF
	 /vnXdpsgR2YZyuFKy6X5HF0suUkYLY7GP0nrloNvqqVSfVOSzUsJHWJHmU7jf5b2C/2cq
	 EP10lsRk6vhlXInN3G3GsjVDhLsdnpPXhU4/8yqiTVQc8fEQGTrFPnErp9Fxnp3Vzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823676;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=B06mPtPW6oH/A9vypaAUdxh/edJt5aufBQKUDIGLo/M=;
	b=LRqdBUlZ1yh+3Gj+1ZD2wmVnfB8u7eOokZLTEmFPzVHef6Nc8d+yAVURPsYzF4RfsPvm
	 Zh2n9sJ8KgW6yKJOdKtc9HMGoSzZ2mCUjO9t7M2WQ1piX7qWGWlqyKkHZNoCmiUOqKhVx
	 JdfI3bJ10qlu9oNsr7wy+7WW0w1IpvYU/vsRk0RJNAqQ3lK54Dch9r6rP5Rq5bDopZREk
	 Yl/dtC8W+SG9zP7tZpm2H8eNQ2Te7iOV29zEaXDDkn5x6tEJU1+QJzlifZa3k+XHBY57V
	 faVPTmE42jIXe3EtMgce43Rz4RHsvQFK3Fx6vAarP1nuMGIJEe9zd8pP0SHhnH9o1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2NaFWBFw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nOTo8ieK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=n0kF0kJv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/Jh9Bh6D";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C4A606BEB1
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 13:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C4A606BEB1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2NaFWBFw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nOTo8ieK;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=n0kF0kJv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/Jh9Bh6D
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B9A721F808;
	Wed,  9 Dec 2026 13:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796823674; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B06mPtPW6oH/A9vypaAUdxh/edJt5aufBQKUDIGLo/M=;
	b=2NaFWBFw4iRerANFnTnZ0ajPjcyj8W+6l5ORWaLSTUwk3HEbDuhpX6nkFHMwczY40LV5kA
	CCMkGn9grYcZdb6uZUd8NqXmxJHQHlPLhyVm6VxGtYjZJ42juMxlxH17erwPM/TcTta0yg
	paI/ZbcGW8zPf+lexajdycHNGPfspWI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796823674;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B06mPtPW6oH/A9vypaAUdxh/edJt5aufBQKUDIGLo/M=;
	b=nOTo8ieKsVX5NljwmU2edkDkJYtBRaVblvNddxOCVPumcKMH1z41g9ODT1NxAWhgFLviIF
	PgK7O93XMF3Yk6Dg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=n0kF0kJv;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="/Jh9Bh6D"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796823672; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B06mPtPW6oH/A9vypaAUdxh/edJt5aufBQKUDIGLo/M=;
	b=n0kF0kJvTX3J/0Ek4Rs9lRlXk5cQcdG6O4VjgIm0nsdp7AdoZFzX9laoYIlcNCOUMA/8yj
	SqXt5qwOkCN615wRUdfpSqwtwU2zVzBOiVoBmLDyQXmZPV0AKAjT0gZBFOYwXDn6egA4sG
	HxIs9rZeZxTp1OoHIgByspEudPw5U/Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796823672;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B06mPtPW6oH/A9vypaAUdxh/edJt5aufBQKUDIGLo/M=;
	b=/Jh9Bh6D01CrNsmrC6L2s906p2xPgJil6Ozs7wX/Qfn02Nx9yxR7q2Lyn046IY6S3kj/FW
	t/Mr8I38EsK4VuBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5EEE3134C6;
	Wed,  9 Dec 2026 13:41:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Zq9IEHhaGWtLDQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 13:41:12 +0000
Message-ID: <b7b5f527-fb63-429d-b2c1-3f1541ebb3b2@suse.de>
Date: Wed, 9 Dec 2026 14:41:12 +0100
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
Subject: Re: [PATCH v8 10/15] nvme: allow to pass in key description as dhchap
 secret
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
 <20261208-dhchap-keyring-v4-v8-10-78b559207d47@kernel.org>
 <sashiko-outbox-256497@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256497@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: B9A721F808
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	URIBL_BLOCKED(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -13.50

On 12/8/26 1:45 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] nvmet-auth: unbalanced up_read() and unlocked key read in
>    configfs show
> - [High] nvmet-auth: ERR_PTR deref and stale lookup error in
>    nvmet_auth_update_key()
> - [Medium] nvme: nvme_dhchap_psk_lookup() disables recursive keyring
>    search
> - [Medium] nvme: nvme_auth_extract_key() masks lookup errors and warns
>    via create fallback
> - [Low] nvme: plaintext DH-HMAC-CHAP secrets logged via pr_debug()
> - [Low] nvme: ABI docs and commit message omit key description
>    sysfs/configfs changes
> --
> 
> commit 52f867bbac82711689f1e1f98d93a43ce78c2abb
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme: allow to pass in key description as dhchap secret
> 
> This commit updates nvme_auth_extract_key() to look up a pre-populated
> DH-HMAC-CHAP key by description before falling back to generating a new
> key from raw secret data, and tracks whether a key was generated so that
> only generated keys are revoked on cleanup or replacement.
> 
>> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
>> index ce16e7bf0c0ed..15e72fe8868af 100644
>> --- a/drivers/nvme/common/auth.c
>> +++ b/drivers/nvme/common/auth.c
> 
> [ ... ]
> 
>> -struct key *nvme_auth_extract_key(const char *secret, size_t secret_len)
>> +struct key *nvme_auth_extract_key(const char *input, size_t input_len,
>> +				  bool *generated)
>>   {
>>   	struct key *key;
>>   
>> -	key = nvme_dhchap_psk_create(secret, secret_len);
>> +	/* Check if @input is a key description */
>> +	key = nvme_dhchap_psk_lookup(input);
>>   	if (!IS_ERR(key)) {
>> +		*generated = false;
>> +		return key;
>> +	}
> 
> [Severity: Medium]
> Can nvme_dhchap_psk_lookup() find pre-populated keys stored in keyrings
> linked into .nvme?
> 
> drivers/nvme/common/keytype_dhchap.c:nvme_dhchap_psk_lookup() {
> 	...
> 	keyref = keyring_search(make_key_ref(keyring, true),
> 				&nvme_dhchap_psk_key_type,
> 				identity, false);
> 	...
> }
> 
> With recurse set to false, keyring_search() does not set
> KEYRING_SEARCH_RECURSE and search_nested_keyrings() skips linked child
> keyrings.  Any key in a linked keyring misses lookup, falls through to
> nvme_dhchap_psk_create(), and fails with -EINVAL.
> 
Fixed for the next round.

> [Severity: Low]
> Does calling nvme_dhchap_psk_lookup() on raw secrets expose plaintext
> DH-HMAC-CHAP keys to the kernel log when debug logging is enabled?
> 
> nvme_dhchap_psk_lookup() prints identity verbatim in pr_debug() both
> before the search and on lookup failure, so every raw DHHC-1 secret is
> logged to dmesg.  (nvmf_parse_options() in drivers/nvme/host/fabrics.c
> similarly logs host_secret and ctrl_secret via pr_debug().)
> 
>> +	/* Generate a key from @input data */
>> +	key = nvme_dhchap_psk_create(input, input_len);
>> +	if (!IS_ERR(key)) {
>> +		*generated = true;
>>   		pr_debug("generated dhchap key %s\n",
>>   			 key->description);
>>   	}
> 
> [Severity: Medium]
> Does falling back unconditionally to nvme_dhchap_psk_create() mask key
> lookup errors and emit misleading warnings?
> 
> When a missing or revoked key description is passed,
> nvme_dhchap_psk_lookup() fails and nvme_dhchap_psk_create() tries to
> parse the description as raw DHHC-1 key data.  That logs a pr_warn()
> with a random UUID and returns -EINVAL instead of -ENOKEY or
> -EKEYREVOKED.
> 
> Disambiguating raw DHHC-1 secrets from key descriptions before falling
> back would preserve the lookup error and avoid unnecessary keyring
> searches for raw secrets.
> 
Switched to key_serial() for the next round.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 1dcf1bcb5d4c8..768e167cb283c 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
>> @@ -833,13 +833,14 @@ static ssize_t dhchap_secret_show(struct device *dev,
>>   	down_read(&key->sem);
>>   	if (key_validate(key))
>>   		count = sysfs_emit(buf, "<invalidated>\n");
>> -	else {
>> +	else if (ctrl->host_key_generated) {
>>   		count = key->type->read(key, buf, PAGE_SIZE);
>>   		if (count > 0) {
>>   			buf[count] = '\n';
>>   			count++;
>>   		}
>> -	}
>> +	} else
>> +		count = sysfs_emit(buf, "%s\n", key->description);
>>   	up_read(&key->sem);
> 
> [Severity: Low]
> Should Documentation/ABI/stable/sysfs-nvme,
> Documentation/ABI/stable/configfs-nvmet, and the commit message be
> updated for this ABI change?
> 
> Both sysfs (dhchap_secret, dhchap_ctrl_secret) and configfs (dhchap_key,
> dhchap_ctrl_key) now accept key descriptions on write and return
> key->description instead of raw key data on read for pre-populated keys,
> whereas the ABI docs still state that input must use the "DHHC-1:" format
> and the commit message does not mention the read-back change.
> 
Fixed for the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index bc645cccdd5cd..3ee2b887d4dd3 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
> 
> [ ... ]
> 
>> @@ -55,40 +62,43 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>>   			set_ctrl ? "ctrl" : "host", key_serial(key));
>>   		return PTR_ERR(key);
>>   	}
>> -	pr_debug("%s: revoke %s key %08x\n", __func__,
>> -		 set_ctrl ? "ctrl" : "host", key_serial(key));
>> -	key_revoke(key);
>> +	if (generated) {
>> +		pr_debug("%s: revoke %s key %08x\n", __func__,
>> +			 set_ctrl ? "ctrl" : "host", key_serial(key));
>> +		key_revoke(key);
>> +	}
>>   	key_put(key);
>>   	return 0;
>>   }
> 
> [Severity: High]
> Can key_serial(key) dereference an error pointer when key_lookup() fails
> here?
> 
> struct nvmet_host stores only key_serial_t without holding a key
> reference, so old_key_id can be unlinked and garbage-collected before
> the host key is replaced or removed via rmdir.  key_lookup(old_key_id)
> then returns ERR_PTR(-ENOKEY), and key_serial(key) only guards against
> NULL (key ? key->serial : 0), causing a kernel oops.
> 
> In addition, old_key_id is still looked up when generated is false, and
> returning PTR_ERR(key) reports an error to configfs after
> host->dhchap_key or host->dhchap_ctrl_key has already been overwritten.
> Checking (!old_key_id || !generated), logging old_key_id instead of
> key_serial(key), and returning 0 when an old generated key is already
> gone avoids both issues.
> 
Already fixed with an update to a previous patch.

> [ ... ]
> 
>> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
>> index c615c9a14b6c1..1e14a2a31d8a7 100644
>> --- a/drivers/nvme/target/configfs.c
>> +++ b/drivers/nvme/target/configfs.c
>> @@ -2247,13 +2247,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>>   	} else {
>>   		if (nvme_dhchap_validate_key(key))
>>   			ret = sprintf(page, "<invalid>\n");
>> -		else {
>> +		else if (host->dhchap_key_generated) {
>>   			ret = key->type->read(key, page, PAGE_SIZE);
>>   			if (ret > 0) {
>>   				page[ret] = '\n';
>>   				ret++;
>>   			}
>> -		}
>> +		} else
>> +			ret = scnprintf(page, PAGE_SIZE,
>> +					"%s\n", key->description);
>>   		up_read(&key->sem);
>>   		key_put(key);
>>   	}
> 
> [Severity: High]
> Does nvmet_host_dhchap_key_show() call key->type->read() without holding
> key->sem and then perform an unbalanced up_read(&key->sem)?
> 
> key_lookup() does not lock key->sem, and nvme_dhchap_validate_key()
> releases it before returning:
> 
> drivers/nvme/common/keytype_dhchap.c:nvme_dhchap_validate_key() {
> 	...
> 	down_read(&key->sem);
> 	ret = key_validate(key);
> 	if (!ret && key->type != &nvme_dhchap_psk_key_type)
> 		ret = -EKEYREJECTED;
> 	up_read(&key->sem);
> 	return ret;
> }
> 
> Every read of a configured dhchap_key or dhchap_ctrl_key executes an
> unbalanced up_read(&key->sem), corrupting the rw_semaphore so later
> down_write(&key->sem) callers such as key_revoke() can hang permanently.
> For generated keys, key->type->read() also calls
> user_key_payload_locked(key) without key->sem held, racing with
> concurrent key revocation or updates.
> 
> The same issue applies to nvmet_host_dhchap_ctrl_key_show().
> 
Already fixed with an update to a previous patch.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
