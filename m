Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513418;
	b=qQVox1dlNCAwmQMPG8GwMo3czt85ozI7YOZH7P7oB+rsdT6UKi09CR76CfoY3TpMgK4U
	 u4sWHLkljg8wCz+TKfArTiqQIv2QaP5Du8O1BfIfObZs4AIPR9qTqhCqAMk4iys3z69PV
	 VgrgFq4/3ICOVdlbDjmVx/bLIPa5rVhHQumgxGsK8RNhRzPi2cl+kCvFkxDQMeexanE2o
	 W5svDhOd6MhZonNJz8DPjUh+UqpZnpSx69M5ZWLEiT5qQi6x9TL16V9cxFqNzsj9SxyyK
	 gpivaifFliSKnhVQw7Ms5l+8h2vddoPIEzs31A3lJaJHqkN7Ngsmd4EjDdjmp7vcR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513418;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=dTjLUpIKEfaRWOpseu94t03y4iemC+1qUYxYZ4Y+IZs=;
	b=mYj8HF6AwbvRzhZrUkA2E2Nkwepk3Yk1VjB6R0a0j64jNpjT09BPtkxaIhMwfO/RUhoN
	 FRwnGFqtwg+3nQst16KHVLrR6qlqvpmxdEtzgQHFFLkjptFFQWktLg4R6i9slQ5MZHtM+
	 csXiRAGdg92ejwVdzkpTG7zYH91ocs2grf94dcCEpel77Qpj73qG/4ZqTh08F/fDjxT57
	 9NDIzpmR8mZsACD++xhqYkZE7VuQH15yKA+RkN2sIj/LuYs5AScbGeDWL5g/PeaKd7TTE
	 jtvnYFRxBQ9IlL/QIhCSBl9oRkdMFGyMAqgRvfXzO5p03GY5xmRScdDoy7vSPB63zJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=n6U77vEV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=L5J2I3js;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IvZ9CrCT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PwS2lp5R;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0E9606A333
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 13:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=n6U77vEV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=L5J2I3js;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IvZ9CrCT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=PwS2lp5R
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 08EF022287;
	Thu, 17 Dec 2026 13:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797513415; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dTjLUpIKEfaRWOpseu94t03y4iemC+1qUYxYZ4Y+IZs=;
	b=n6U77vEVN7SPfAE3LHAyfFMIhGrY9HNb+ap8jHCEc/vz6NOCYOPBediC8/1RivFcNoe40J
	QTqsVBnALWnrYDryiIvWQvZ8s5H6OfxqtNxUux9oUAKkdQk9hoWRgUpLnL+LjNWt+Xqafw
	UxrjkpO62ODeUeJsZCmlRxqoJhozxpw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797513415;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dTjLUpIKEfaRWOpseu94t03y4iemC+1qUYxYZ4Y+IZs=;
	b=L5J2I3jsQEERpaNBCl5rXhLV6irBg63D68AkC1PFhSNHhaAa/khPHl0k3psyltZNy00rsa
	IQr5liDr7TXbalAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797513414; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dTjLUpIKEfaRWOpseu94t03y4iemC+1qUYxYZ4Y+IZs=;
	b=IvZ9CrCT67jw4PrQyUblzKfeDbuq4SkH2T4Ev9rAMYJ9NlQxRIdVUf8QlA6Ebypl+Y7m/F
	YbiT0k7Zh1G3/Kp+u/bXGzKd3MWKMu+ZHo2045x/vWAEtRMUDgq6sr7EqAhrr5CMrZSi2P
	WCp3Q96coHm7fNeeRd9FjhoTgZIfdsQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797513414;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dTjLUpIKEfaRWOpseu94t03y4iemC+1qUYxYZ4Y+IZs=;
	b=PwS2lp5RkuwEGn0Mjl8Oh8a/l/5/8/3RMSJ2JqqhaYZG0NbmN75X34XdZQJTDV4lJBuZAh
	kUiD+SWFruKIkdCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2B16213408;
	Thu, 17 Dec 2026 13:16:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Z2jeBMXgI2vhUAAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 13:16:53 +0000
Message-ID: <b065ebaf-95c9-41ec-ba11-0b455b43f08a@suse.de>
Date: Thu, 17 Dec 2026 14:16:52 +0100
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
Subject: Re: [PATCH v10 11/11] nvme-auth: distinguish between generated and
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
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-11-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273555@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273555@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.79
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.infradead.org,vger.kernel.org,gmail.com];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On 12/16/26 5:59 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [Critical] nvmet-auth: unbalanced key_get/key_put in
>    nvmet_auth_sq_free() causes UAF
> - [Critical] nvmet-auth: NULL sq->ctrl deref and key refcount underflow
>    in auth sq helpers
> - [High] nvme-auth: NULL dereference in user_read() on revoked
>    DH-HMAC-CHAP keys
> - [High] nvmet-auth: unsynchronized ctrl key release in
>    nvmet_setup_auth() causes UAF
> - [High] nvmet-auth: cross-queue UAF on ctrl keys in nvmet_setup_auth()
> - [Medium] nvme-auth: bare hex serial in dhchap_secret_show() breaks
>    base-0 parsing
> - [Medium] nvme-keyring: missing inline on !CONFIG_NVME_KEYRING
>    nvme_keyring_validate()
> - [Low] nvme-auth: ABI docs and commit log omit key serial
>    sysfs/configfs changes
> - [Low] nvme-auth: premature key creation before generated check in
>    sysfs store
> --
> 
> commit 49a142db6f25398433d25e957569294d722bd40a
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: distinguish between generated and pre-provisioned keys
> 
> This commit adds flags to distinguish auto-generated from pre-provisioned
> DH-HMAC-CHAP keys on both the NVMe host and target, adds kxchap_host_key
> and kxchap_ctrl_key fabrics connect options, and allows triggering host
> re-authentication through sysfs for pre-provisioned keys.
> 
>> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
>> index 2602a4e32f9b9..e84822b70a0d7 100644
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -191,13 +191,17 @@ Contact:	Hannes Reinecke <hare@suse.de>
>>   Description:
>>   		kxchap_host_key: Shows the key serial (in hexadecimal format)
>>   		of the key containing the DH-HMAC-CHAP secret for this controller.
>> -		Reading returns an empty string if not set or an error code
>> -		if the key is invalid.
>> +		Reading returns an empty string if not set or an error
>> +		if the key is invalid. Writing the key serial of
>> +		a pre-provisioned key triggers re-authentication with
>> +		the current key contents; this allows to rotate a
>> +		pre-provisioned key by updating the key contents.
>> +		Writing is not permitted for generated keys.
> 
> [Severity: Low]
> Should Documentation/ABI/stable/sysfs-nvme (for dhchap_secret and
> dhchap_ctrl_secret) and Documentation/ABI/stable/configfs-nvmet (for
> dhchap_key and dhchap_ctrl_key) also be updated?
> 
> Both stable ABI documents still describe those attributes as only reading
> and writing "DHHC-1:" strings, whereas this patch makes pre-provisioned
> keys return key serials on read, reject writes with -EPERM on host sysfs,
> and accept numeric key serials on target configfs.  The commit message also
> omits these read-back and write changes as well as the new
> kxchap_host_key= and kxchap_ctrl_key= fabrics connect options.
> 
Updated the documentation for the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index d1f57f715be0a..1653afb07036e 100644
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
>>   	up_read(&key->sem);
>>   	mutex_unlock(&ctrl->dhchap_auth_mutex);
> 
> [Severity: Medium]
> Should dhchap_secret_show() and dhchap_ctrl_secret_show() format the key
> serial as "0x%08x\n" instead of bare "%08x\n"?
> 
> kxchap_host_key_show() and kxchap_ctrl_key_show() emit "0x%08x\n" (while
> target configfs emits "%d\n"), and every key serial write parser uses base
> 0 (kstrtos32(..., 0, ...) or match_int()).  Bare "%08x" cannot round-trip
> into those parsers: serials with hex digits a-f fail with -EINVAL, and
> leading-zero or all-digit serials are silently misparsed as octal or
> decimal.
> 
Fixed for the next version.

>> @@ -861,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   	if (!dhchap_secret)
>>   		return -ENOMEM;
>>   	memcpy(dhchap_secret, buf, len);
>> +	/* Only generated keys can be set via sysfs */
>>   	key = nvme_dhchap_psk_create(dhchap_secret, len);
>>   	if (IS_ERR(key)) {
>>   		kfree_sensitive(dhchap_secret);
>> @@ -868,6 +873,16 @@ static ssize_t dhchap_secret_store(struct device *dev,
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
>> +		kfree_sensitive(dhchap_secret);
>> +		return -EPERM;
>> +	}
> 
> [Severity: Low]
> Can dhchap_secret_store() and dhchap_ctrl_secret_store() check
> ctrl->host_key_generated / ctrl->ctrl_key_generated before calling
> nvme_dhchap_psk_create()?
> 
> Right now, writing a non-DHHC string (such as a key serial) to a
> pre-provisioned controller returns -EINVAL from nvme_dhchap_psk_create()
> instead of -EPERM, and writing a valid DHHC-1: secret transiently creates,
> links, and invalidates a key in nvme_keyring just to return -EPERM.
> 
Moved the check for pre-populated keys to the start of the function.

> [ ... ]
> 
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
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	old_key = ctrl->host_key;
>> +	if (!old_key) {
>> +		ret = -ENOKEY;
>> +		goto out_unlock;
>> +	}
>> +	down_read(&old_key->sem);
>> +	if (old_key && ctrl->host_key_generated) {
>> +		/* Cannot update / refresh generated key */
>> +		dev_warn(ctrl->device, "cannot change generated host key %08x\n",
>> +			 key_serial(old_key));
>> +		ret = -EPERM;
>> +	} else if (key_serial(old_key) != key_id) {
>> +		dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
>> +			 key_id);
>> +		ret = -EBUSY;
>> +	} else {
>> +		ret = nvme_dhchap_validate_key(old_key);
>> +		if (ret)
>> +			dev_warn(ctrl->device, "host key %08x invalid\n",
>> +				 key_serial(old_key));
>> +	}
>> +	up_read(&old_key->sem);
>> +out_unlock:
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +	if (!ret) {
>> +		/* Start re-authentication */
>> +		dev_info(ctrl->device, "re-authenticating controller\n");
>> +		queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>> +		flush_work(&ctrl->dhchap_auth_work);
>> +	}
>> +	return ret ? ret : count;
>> +}
> 
> [Severity: High]
> Can revoking a pre-provisioned key cause a NULL pointer dereference in
> user_read() during authentication or re-authentication?
> 
> Because pre-provisioned keys can be revoked from userspace (keyctl revoke),
> user_revoke() clears key->payload.rcu_data0 to NULL while leaving
> key->state as KEY_IS_POSITIVE.  kxchap_host_key_store() and
> kxchap_ctrl_key_store() drop old_key->sem before queueing dhchap_auth_work,
> and nvme_auth_transform_key() only checks key_is_negative(key) before
> calling user_read():
> 
user_revoke() has been removed from the next version.

>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 6339ac3731ced..e359e41a93563 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
> 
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
> Can this key-clearing path race with concurrent I/O queue authentication or
> nvmet_auth_sq_free() and trigger a use-after-free on ctrl->host_key or
> ctrl->ctrl_key?
> 
> nvmet_execute_auth_send() on qid 0 calls nvmet_setup_auth() holding only
> sq0->auth_lock and shared nvmet_config_sem, while an I/O queue (qid > 0)
> holds only its own sqN->auth_lock (or no auth lock during
> nvmet_sq_destroy()).  Once configfs clears host->dhchap_key, ctrl->host_key
> holds the final reference:
> 
> CPU0 (admin sq0)                  CPU1 (I/O sqN)
> nvmet_execute_auth_send()
>    mutex_lock(&sq0->auth_lock)
>    nvmet_setup_auth()
>      down_read(&nvmet_config_sem)
>                                    nvmet_execute_auth_send()
>                                      mutex_lock(&sqN->auth_lock)
>                                      nvmet_auth_reply()
>                                        nvmet_auth_host_hash(ctrl->host_key)
>      key_put(ctrl->host_key)
>        [refcount -> 0, key freed]
>      ctrl->host_key = NULL
>                                          nvme_auth_transform_key(key)
>                                            down_read(&key->sem)  <-- UAF
> 
> The same lack of controller-level serialization also lets
> nvmet_auth_sq_free() on sqN read a stale or replaced sq->ctrl->host_key
> pointer, and lets ctrl->host_key become NULL between the check in
> nvmet_auth_reply() and its dereference.
> 
I have added distinct 'host_key' and 'ctrl_key' pointer to struct 
nvmet_sq, so each queue will keep its own reference.

> [Severity: High]
> Does the same cross-queue use-after-free happen when a host key is rotated
> in configfs and qid 0 runs nvmet_setup_auth() concurrently with an I/O
> queue?
> 
> Because struct nvmet_sq does not store its own pinned key references,
> nvmet_auth_host_hash() and nvmet_auth_ctrl_hash() on qid >= 1 pass bare
> ctrl->host_key and ctrl->ctrl_key into nvme_auth_transform_key() with no
> lock shared with qid 0.  Pinning per-SQ key snapshots under a
> controller-level lock would protect both clearing and replacement.
> 
See above; added per-queue key pointers.

>> @@ -252,6 +279,8 @@ void nvmet_auth_sq_free(struct nvmet_sq *sq)
>>   	kfree(sq->dhchap_skey);
>>   	sq->dhchap_skey = NULL;
>>   	sq->dhchap_skey_len = 0;
>> +	key_put(sq->ctrl->host_key);
>> +	key_put(sq->ctrl->ctrl_key);
>>   }
> 
> [Severity: Critical]
> Do these unconditional key_put() calls in nvmet_auth_sq_free() underflow
> the key refcount and cause a use-after-free?
> 
> nvmet_auth_sq_init() only runs once when a queue is initialized (before
> nvmet_setup_auth() even populates ctrl->host_key and ctrl->ctrl_key),
> whereas nvmet_auth_sq_free() is called on every NEGOTIATE, on SUCCESS1 or
> FAILURE1 in nvmet_execute_auth_receive(), on SUCCESS2 or FAILURE2 in
> nvmet_execute_auth_send(), and again in nvmet_auth_sq_destroy().
> 
> A single normal bidirectional handshake followed by teardown executes four
> unmatched key_put() calls, and a remote peer can send repeated NEGOTIATE
> commands to drop the refcount arbitrarily, freeing keys still referenced by
> the controller, nvmet_host, and keyring.
> 
Fixed with the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
>> index 34c2e14d0bd92..d865787b096fd 100644
>> --- a/drivers/nvme/target/fabrics-cmd-auth.c
>> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
>> @@ -41,6 +41,8 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
>>   	sq->auth_expiry_active = false;
>>   	sq->authenticated = false;
>>   	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
>> +	key_get(sq->ctrl->host_key);
>> +	key_get(sq->ctrl->ctrl_key);
>>   }
> 
> [Severity: Critical]
> Does nvmet_auth_sq_init() dereference a NULL sq->ctrl on every queue
> creation?
> 
> nvmet_sq_init() calls nvmet_auth_sq_init(sq) before Fabrics Connect
> attaches sq->ctrl, and even nvmet_sq_create() assigns sq->ctrl only after
> nvmet_sq_init() returns.  Likewise, nvmet_sq_destroy() calls
> nvmet_auth_sq_destroy() -> nvmet_auth_sq_free() on queues torn down before
> Connect while sq->ctrl is still NULL, causing a NULL pointer dereference
> whenever a remote peer connects with CONFIG_NVME_TARGET_AUTH enabled.
> 
see above. Fixed with a per-queue key pointer.

> [ ... ]
> 
>> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
>> index 7d27a462db4a8..927b39e93f1aa 100644
>> --- a/include/linux/nvme-keyring.h
>> +++ b/include/linux/nvme-keyring.h
>> @@ -28,6 +28,7 @@ static inline int nvme_tls_psk_validate_key(struct key *key)
>>   #if IS_ENABLED(CONFIG_NVME_KEYTYPE_DHCHAP)
>>   u8 nvme_dhchap_psk_hash(struct key *key);
>>   int nvme_dhchap_validate_key(struct key *key);
>> +struct key *nvme_dhchap_lookup_key(key_serial_t key_id);
>>   #else
>>   static inline u8 nvme_dhchap_psk_hash(struct key *key)
>>   {
>> @@ -37,6 +38,10 @@ static inline int nvme_dhchap_validate_key(struct key *key)
>>   {
>>   	return -EKEYREJECTED;
>>   }
>> +static inline struct key *nvme_dhchap_lookup_key(key_serial_t key_id)
>> +{
>> +	return ERR_PTR(-ENOKEY);
>> +}
>>   #endif
> 
> [Severity: Medium]
> Is the !CONFIG_NVME_KEYRING stub for nvme_keyring_validate() below in this
> header missing the inline qualifier?
> 
> include/linux/nvme-keyring.h:nvme_keyring_validate() {
> static int nvme_keyring_validate(struct key *keyring)
> {
> 	return -EKEYREJECTED;
> }
> }
> 
> Introduced in commit "nvme-keyring: drop nvme_tls_psk_revoked()", this
> triggers -Wunused-function (and fails CONFIG_WERROR=y builds) in every
> translation unit that includes linux/nvme-keyring.h without calling
> nvme_keyring_validate(), such as drivers/nvme/host/sysfs.c, when
> CONFIG_NVME_KEYRING=n.
> 
Fixed with previous patches.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
